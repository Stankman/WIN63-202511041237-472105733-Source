package com.sulake.habbo.catalog.guilds
{
   import _SafePkg_162._SafeCls_766;
   import _SafePkg_166._SafeCls_971;
   import com.sulake.habbo.catalog.HabboCatalog;
   import com.sulake.habbo.catalog.viewer.widgets.GuildSelectorCatalogWidget;
   
   public class GuildMembershipsController
   {
      
      private var _catalog:HabboCatalog;
      
      private var _SafeStr_7238:GuildSelectorCatalogWidget;
      
      public function GuildMembershipsController(param1:HabboCatalog)
      {
         super();
         _catalog = param1;
      }
      
      public function dispose() : void
      {
         _catalog = null;
         _SafeStr_7238 = null;
      }
      
      public function get catalog() : HabboCatalog
      {
         return _catalog;
      }
      
      public function registerGuildSelectorWidget(param1:GuildSelectorCatalogWidget) : void
      {
         _SafeStr_7238 = param1;
         _catalog.connection.send(new _SafeCls_971());
      }
      
      public function unregisterGuildSelectorWidget(param1:GuildSelectorCatalogWidget) : void
      {
         if(_SafeStr_7238 == param1)
         {
            _SafeStr_7238 = null;
         }
         else
         {
            _SafeCls_48.log("ERROR: Tried to unregister a nonregistered group selector catalog widget");
         }
      }
      
      public function onGuildMembershipsMessageEvent(param1:_SafeCls_766) : void
      {
         var _loc2_:Array = param1.guilds.slice(0,param1.guilds.length);
         if(_SafeStr_7238 && !_SafeStr_7238.disposed)
         {
            _SafeStr_7238.populateAndSelectFavorite(_loc2_);
            _SafeStr_7238.selectFirstOffer();
         }
      }
      
      public function onGuildVisualSettingsChanged(param1:int) : void
      {
         if(_SafeStr_7238 != null)
         {
            _catalog.connection.send(new _SafeCls_971());
         }
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_48 = "_-G2a"
 * @identifier _SafeCls_766 = "_-J2e"
 * @identifier _SafeCls_971 = "_-Z1L"
 * @identifier _SafePkg_162 = "_-529"
 * @identifier _SafePkg_166 = "_-71J"
 * @identifier _SafeStr_7238 = "_-X1R"
 */
