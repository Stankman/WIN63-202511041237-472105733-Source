package com.sulake.habbo.catalog.viewer.widgets
{
   import com.sulake.core.window._SafeCls_5986;
   import com.sulake.core.window.components._SafeCls_6062;
   import com.sulake.habbo.catalog.guilds.GuildMembershipsController;
   import com.sulake.habbo.catalog.viewer.widgets.events.CatalogWidgetGuildSelectedEvent;
   import com.sulake.habbo.window.widgets._SafeCls_6241;
   
   public class GuildBadgeViewCatalogWidget extends CatalogWidget implements _SafeCls_6184
   {
      
      private var _SafeStr_7623:GuildMembershipsController;
      
      public function GuildBadgeViewCatalogWidget(param1:_SafeCls_5986, param2:GuildMembershipsController)
      {
         super(param1);
         _SafeStr_7623 = param2;
      }
      
      override public function dispose() : void
      {
         if(!disposed)
         {
            _SafeStr_7623 = null;
            super.dispose();
         }
      }
      
      override public function init() : Boolean
      {
         if(!super.init())
         {
            return false;
         }
         attachWidgetView("guildBadgeViewWidget");
         events.addEventListener("GUILD_SELECTED",onGuildSelected);
         return true;
      }
      
      private function onGuildSelected(param1:CatalogWidgetGuildSelectedEvent) : void
      {
         if(disposed)
         {
            return;
         }
         var _loc2_:_SafeCls_6241 = _SafeCls_6062(_window.findChildByName("badge")).widget as _SafeCls_6241;
         if(_loc2_ != null)
         {
            _loc2_.badgeId = param1.badgeCode;
            _loc2_.groupId = param1.guildId;
         }
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_5986 = "_-Ru"
 * @identifier _SafeCls_6062 = "_-I1g"
 * @identifier _SafeCls_6184 = "_-HU"
 * @identifier _SafeCls_6241 = "_-aM"
 * @identifier _SafeStr_7623 = "_-W1H"
 */
