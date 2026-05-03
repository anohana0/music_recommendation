module.exports = {
  devServer: {
    port: 8081,
    hot: false,     //false 表示热更新功能被禁用，代码修改后不会自动刷新页面的部分内容
    liveReload: false   //false 表示当代码发生变化时，浏览器不会自动刷新整个页面
  }
};
