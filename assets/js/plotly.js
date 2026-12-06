import { plotlyDarkLayout, plotlyLightLayout } from './theme.js';

// This module is imported only when a page contains a Plotly code block.
function loadPlotly() {
  if (window.Plotly) return Promise.resolve(window.Plotly);

  return new Promise((resolve, reject) => {
    const script = document.createElement('script');
    script.src = new URL('./plotly.min.js', import.meta.url).href;
    script.onload = () => resolve(window.Plotly);
    script.onerror = () => reject(new Error('Unable to load Plotly'));
    document.head.append(script);
  });
}

export async function renderPlotlyCharts() {
  const elements = document.querySelectorAll('pre>code.language-plotly');
  if (!elements.length) return;

  const Plotly = await loadPlotly();
  for (const element of elements) {
    const chart = document.createElement('div');
    const specification = JSON.parse(element.textContent);
    const dark = document.documentElement.getAttribute('data-theme') === 'dark';
    const theme = dark ? plotlyDarkLayout : plotlyLightLayout;
    const layout = specification.layout || {};
    layout.template = { ...theme, ...(layout.template || {}) };

    element.parentElement.after(chart);
    try {
      await Plotly.react(chart, specification.data, layout, { responsive: true });
      element.parentElement.classList.add('hidden');
    } catch (error) {
      chart.remove();
      throw error;
    }
  }
}
