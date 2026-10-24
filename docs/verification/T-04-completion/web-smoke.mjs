import assert from 'node:assert/strict';
import React from 'react';
import {renderToString} from 'react-dom/server';
import {QueryClient} from '@tanstack/react-query';
import i18next from 'i18next';
import {initReactI18next} from 'react-i18next';

await i18next.use(initReactI18next).init({lng:'vi',fallbackLng:'en',resources:{
  vi:{translation:{ready:'San sang'}},en:{translation:{ready:'Ready'}}
}});
assert.equal(i18next.t('ready'),'San sang');
await i18next.changeLanguage('en');
assert.equal(i18next.t('ready'),'Ready');
const html=renderToString(React.createElement('p',null,i18next.t('ready')));
assert.equal(html,'<p>Ready</p>');
const client=new QueryClient();
assert.equal(await client.fetchQuery({queryKey:['probe'],queryFn:async()=>42}),42);
client.clear();
console.log(JSON.stringify({result:'WEB_RENDER_I18N_QUERY_PASSED',react_ssr:true,vi_en:true,query:true}));
