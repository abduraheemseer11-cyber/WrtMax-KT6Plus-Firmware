'use strict';
'require view';
'require rpc';
return view.extend({
  load: function() { return Promise.all([rpc.declare({object:'system',method:'info'})()]); },
  render: function(data) {
    var box = E('div', {'class':'cbi-map'}, [
      E('h2', {}, ['WrtMax']),
      E('p', {}, ['Live data is read from the router. Unavailable driver telemetry is not synthesized.']),
      E('pre', {}, [JSON.stringify(data[0] || {}, null, 2)])
    ]);
    return box;
  }
});
