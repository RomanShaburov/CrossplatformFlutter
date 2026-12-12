{{flutter_js}}
{{flutter_build_config}}

async function startCatalog() {
  if ('serviceWorker' in navigator) {
    try {
      await navigator.serviceWorker.register('offline_worker.js');
      await navigator.serviceWorker.ready;
      if (!navigator.serviceWorker.controller) {
        await new Promise(resolve => {
          navigator.serviceWorker.addEventListener('controllerchange', resolve, {once: true});
        });
      }
    } catch (error) {
      console.warn('Offline startup is unavailable', error);
    }
  }
  await _flutter.loader.load();
}

startCatalog();
