module.exports = {
  dependency: {
    platforms: {
      android: {
        sourceDir: './src/android',
        packageImportPath: 'import com.ialocation.plugin.RCTIndoorAtlasPackage;',
        packageInstance: 'new RCTIndoorAtlasPackage()',
      },
    },
  },
};
