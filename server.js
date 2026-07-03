import compression from 'compression';
import cors from 'cors';
import express from 'express';
import helmet from 'helmet';
import rateLimit from 'express-rate-limit';
import { paymentsRouter } from './routes/payments.js';
import { authRouter } from './routes/auth.js';
import { adminRouter } from './routes/admin.js';
import { bookingsRouter } from './routes/bookings.js';
import { healthRouter } from './routes/health.js';
import { moviesRouter } from './routes/movies.js';
import { errorHandler } from './middleware/errorHandler.js';
import { env } from './lib/env.js';
import { logger } from './lib/logger.js';
const app = express();
app.use(helmet());
app.use(cors({
    origin: env.CORS_ORIGIN,
    credentials: true,
}));
app.use(compression());
// capture raw body for payment webhooks before JSON parsing
app.use('/payments/webhook', (req, _res, next) => {
    const chunks = [];
    req.on('data', (chunk) => chunks.push(Buffer.from(chunk)));
    req.on('end', () => {
        req.rawBody = Buffer.concat(chunks);
        next();
    });
});
app.use(express.json({ limit: '1mb' }));
app.use((request, response, next) => {
    const startedAt = Date.now();
    response.on('finish', () => {
        logger.info({
            method: request.method,
            path: request.originalUrl,
            statusCode: response.statusCode,
            durationMs: Date.now() - startedAt,
        }, 'request completed');
    });
    next();
});
app.use(rateLimit({
    windowMs: 60_000,
    limit: 120,
    standardHeaders: true,
    legacyHeaders: false,
}));
app.get('/', (_request, response) => {
    response.json({
        service: 'cinevault-backend',
        status: 'ready',
        features: ['auth', 'movies', 'bookings', 'admin', 'payments', 'emails'],
    });
});
app.use('/health', healthRouter);
app.use('/auth', authRouter);
app.use('/movies', moviesRouter);
app.use('/bookings', bookingsRouter);
app.use('/admin', adminRouter);
app.use('/payments', paymentsRouter);
// start workers
import './workers/emailWorker.js';
import './workers/seatExpiryWorker.js';
app.use(errorHandler);
app.listen(env.PORT, () => {
    logger.info({ port: env.PORT }, 'CineVault backend running');
});
//# sourceMappingURL=server.js.map