md build
md build\tmp
md build\tmp\mp3
copy icon.ico              build\tmp
copy 9.html                build\tmp
copy _Gamepad.js           build\tmp
copy Fps.js                build\tmp
copy Screenshot.js         build\tmp
copy d2js.js               build\tmp
copy d2js_gl.js            build\tmp
copy 6_vert.js             build\tmp
copy 6_frag.js             build\tmp
copy 9_vert.js             build\tmp
copy 9_frag.js             build\tmp
copy model_ground.js       build\tmp
copy model_jiki.js         build\tmp
copy model_jiki_shot.js    build\tmp
copy model_enemy01.js      build\tmp
copy model_enemy02.js      build\tmp
copy texture.js            build\tmp
copy electron\api.js       build\tmp
copy electron\index.js     build\tmp
copy electron\preload.js   build\tmp
copy electron\package.json build\tmp
copy mp3\*.*               build\tmp\mp3

set NODE_TLS_REJECT_UNAUTHORIZED=0

cd build
call electron-packager ./tmp webgl_game --app-version=0.0.1 --electron-version=24.1.3 --platform=win32 --arch=x64 --icon=./tmp/icon.ico --overwrite
@echo on
cd ..

pause
