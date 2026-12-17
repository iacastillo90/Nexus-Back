// PM2, para servidores sin Docker.
// Un solo proceso: Socket.IO necesita sesiones fijas (sticky sessions) para
// funcionar en modo cluster. Para escalar, levanta más instancias detrás de un
// proxy con sticky sessions; el adaptador de Redis ya reparte los eventos.
module.exports = {
  apps: [{
    name: 'nexus-api',
    script: 'server.js',
    instances: 1,
    exec_mode: 'fork',
    autorestart: true,
    watch: false,
    max_memory_restart: '1G',
    kill_timeout: 12000,
    env: {
      NODE_ENV: 'development'
    },
    env_production: {
      NODE_ENV: 'production'
    }
  }]
};
