package com.sulake.habbo.catalog.viewer.widgets
{
   import _SafePkg_162._SafeCls_2071;
   import com.sulake.core.window._SafeCls_5986;
   import com.sulake.habbo.catalog.guilds.GuildMembershipsController;
   import com.sulake.habbo.catalog.viewer.widgets.events.CatalogWidgetShowWarningTextEvent;
   
   public class GuildForumSelectorCatalogWidget extends GuildSelectorCatalogWidget
   {
      
      public function GuildForumSelectorCatalogWidget(param1:_SafeCls_5986, param2:GuildMembershipsController)
      {
         super(param1,param2);
      }
      
      override protected function filterGroupMemberships(param1:Array) : Array
      {
         var _loc2_:Array = [];
         var _loc4_:int = _SafeStr_7623.catalog.sessionDataManager.userId;
         var _loc3_:Boolean = _SafeStr_7623.catalog.sessionDataManager.hasSecurity(4);
         for each(var _loc5_ in param1)
         {
            if(!(!_loc5_.hasForum && _loc5_.ownerId != _loc4_ && !_loc3_))
            {
               _loc2_.push(_loc5_);
            }
         }
         return _loc2_;
      }
      
      override protected function selectGroup(param1:_SafeCls_2071) : void
      {
         super.selectGroup(param1);
         events.dispatchEvent(new CatalogWidgetShowWarningTextEvent(param1.hasForum ? "${catalog.alert.group_has_forum}" : ""));
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_2071 = "_-L2D"
 * @identifier _SafeCls_5986 = "_-Ru"
 * @identifier _SafePkg_162 = "_-529"
 * @identifier _SafeStr_7623 = "_-W1H"
 */
