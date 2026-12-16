export function decodeSvgDataUrl(dataUrl) {
  if (!dataUrl || !dataUrl.startsWith('data:image/svg')) return null;
  try {
    const commaIdx = dataUrl.indexOf(',');
    const meta = dataUrl.slice(0, commaIdx);
    const payload = dataUrl.slice(commaIdx + 1);
    if (meta.includes('base64')) return atob(payload);
    return decodeURIComponent(payload);
  } catch (e) {
    console.error('Failed to decode SVG:', e);
    return null;
  }
}

export function encodeSvgDataUrl(svgString) {
  return `data:image/svg+xml;base64,${btoa(unescape(encodeURIComponent(svgString)))}`;
}

export function replaceBlackColor(svgString) {
  return svgString
    .replace(/(fill\s*=\s*["'])\s*#000000\s*(["'])/gi, '$1#adadad$2')
    .replace(/(fill\s*=\s*["'])\s*#000\b\s*(["'])/gi, '$1#adadad$2')
    .replace(/(fill\s*=\s*["'])\s*black\s*(["'])/gi, '$1#adadad$2')
    .replace(/(fill\s*=\s*["'])\s*rgb\(\s*0\s*,\s*0\s*,\s*0\s*\)\s*(["'])/gi, '$1#adadad$2')

    .replace(/(stroke\s*=\s*["'])\s*#000000\s*(["'])/gi, '$1#adadad$2')
    .replace(/(stroke\s*=\s*["'])\s*#000\b\s*(["'])/gi, '$1#adadad$2')
    .replace(/(stroke\s*=\s*["'])\s*black\s*(["'])/gi, '$1#adadad$2')
    .replace(/(stroke\s*=\s*["'])\s*rgb\(\s*0\s*,\s*0\s*,\s*0\s*\)\s*(["'])/gi, '$1#adadad$2')

    .replace(/(fill\s*:\s*)\s*#000000/gi, '$1#adadad')
    .replace(/(fill\s*:\s*)\s*#000\b/gi, '$1#adadad')
    .replace(/(fill\s*:\s*)\s*black\b/gi, '$1#adadad')
    .replace(/(fill\s*:\s*)\s*rgb\(\s*0\s*,\s*0\s*,\s*0\s*\)/gi, '$1#adadad')

    .replace(/(stroke\s*:\s*)\s*#000000/gi, '$1#adadad')
    .replace(/(stroke\s*:\s*)\s*#000\b/gi, '$1#adadad')
    .replace(/(stroke\s*:\s*)\s*black\b/gi, '$1#adadad')
    .replace(/(stroke\s*:\s*)\s*rgb\(\s*0\s*,\s*0\s*,\s*0\s*\)/gi, '$1#adadad')

    .replace(/(\{[^}]*?)fill\s*:\s*#000000/gi, '$1fill:#adadad')
    .replace(/(\{[^}]*?)fill\s*:\s*#000\b/gi, '$1fill:#adadad')
    .replace(/(\{[^}]*?)fill\s*:\s*black\b/gi, '$1fill:#adadad')
    .replace(/(\{[^}]*?)stroke\s*:\s*#000000/gi, '$1stroke:#adadad')
    .replace(/(\{[^}]*?)stroke\s*:\s*#000\b/gi, '$1stroke:#adadad')
    .replace(/(\{[^}]*?)stroke\s*:\s*black\b/gi, '$1stroke:#adadad');
}