# Deploying OctoBot on Railway

This guide explains how to deploy OctoBot on [Railway](https://railway.app).

## Quick Start

1. **Fork or clone this repository**

2. **Create a new Railway project**
   - Go to [Railway Dashboard](https://railway.app/dashboard)
   - Click "New Project"
   - Select "Deploy from GitHub repo"
   - Choose your OctoBot repository

3. **Railway will automatically detect** the `railway.toml` configuration and use `Dockerfile.railway` for the build.

4. **Add a persistent volume** (recommended):
   - In your Railway service settings, add a volume
   - Mount path: `/octobot/user`
   - This preserves your configuration and data between deployments

## Environment Variables

Configure these in the Railway dashboard under your service's "Variables" tab:

### Required Variables

| Variable | Description |
|----------|-------------|
| `PORT` | Automatically set by Railway (do not modify) |

### Optional Variables

| Variable | Default | Description |
|----------|---------|-------------|
| `OCTOBOT_CONFIG` | - | Full OctoBot config as JSON string |
| `IS_CLOUD_ENV` | `false` | Set to `true` for cloud-specific features |
| `USER_ACCOUNT_EMAIL` | - | Email for OctoBot Cloud account |
| `USER_PASSWORD_TOKEN` | - | Password token for cloud auth |
| `COMMUNITY_BOT_ID` | - | Unique bot identifier |
| `FORCED_PROFILE` | - | Profile to auto-select at startup |
| `ENABLE_BACKTESTING` | `True` | Enable/disable backtesting |
| `ENABLE_AUTOMATIONS` | `True` | Enable/disable automations |
| `FORCED_LOG_LEVEL` | - | Override log level (DEBUG, INFO, etc.) |

### Exchange API Keys

For each exchange you want to use, add variables like:
- `EXCHANGE_NAME_API_KEY`
- `EXCHANGE_NAME_API_SECRET`

Or configure them through the OctoBot web interface after deployment.

## Volumes and Persistence

OctoBot uses these directories for data storage:

| Path | Purpose |
|------|---------|
| `/octobot/user` | User configuration, exchange credentials |
| `/octobot/tentacles` | Trading strategies and plugins |
| `/octobot/logs` | Application logs |
| `/octobot/backtesting` | Backtesting data and results |

**Recommended**: Add at least a volume for `/octobot/user` to persist your configuration.

## Resource Requirements

Recommended Railway plan settings:
- **Memory**: 512MB minimum, 1GB+ recommended
- **CPU**: 0.5 vCPU minimum

## Accessing Your Bot

After deployment:
1. Railway provides a public URL for your service
2. Access the OctoBot web interface at: `https://your-app.up.railway.app`
3. Complete the initial setup wizard

## Troubleshooting

### Bot keeps restarting
- Check the deployment logs in Railway dashboard
- Ensure you have enough memory allocated
- Verify environment variables are correctly set

### Can't access web interface
- Confirm the service is deployed and running
- Check that Railway generated a public URL
- The health check endpoint is `/`

### Configuration not persisting
- Add a volume mounted at `/octobot/user`
- Alternatively, use `OCTOBOT_CONFIG` environment variable

### Tentacles not loading
- Add a volume for `/octobot/tentacles`
- Or let OctoBot download them on first start (requires internet)

## Manual Deployment

If you prefer not to use the automatic Railway GitHub integration:

```bash
# Install Railway CLI
npm install -g @railway/cli

# Login to Railway
railway login

# Link to your project
railway link

# Deploy
railway up
```

## Using Docker Image Directly

You can also deploy the pre-built Docker image:

1. In Railway, create a new service
2. Select "Docker Image"
3. Use: `drakkarsoftware/octobot:stable`
4. Add environment variable: `PORT=5001`
5. Configure volumes as needed

## Support

- [OctoBot Documentation](https://www.octobot.cloud/en/guides)
- [OctoBot GitHub Issues](https://github.com/Drakkar-Software/OctoBot/issues)
- [Railway Documentation](https://docs.railway.app)
