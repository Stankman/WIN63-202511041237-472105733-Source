package com.sulake.habbo.catalog.viewer.widgets
{
   import _SafePkg_689._SafeCls_688;
   import com.sulake.core.assets.XmlAsset;
   import com.sulake.core.communication.messages.IMessageEvent;
   import com.sulake.core.window._SafeCls_5959;
   import com.sulake.core.window._SafeCls_5986;
   import com.sulake.core.window.components.IItemGridWindow;
   import com.sulake.core.window.components._SafeCls_6062;
   import com.sulake.core.window.components._SafeCls_6057;
   import com.sulake.core.window.events._SafeCls_5966;
   import com.sulake.habbo.catalog.HabboCatalog;
   import com.sulake.habbo.catalog._SafeCls_5979;
   import com.sulake.habbo.catalog.viewer.widgets.events.CatalogWidgetEvent;
   import com.sulake.habbo.catalog.viewer.widgets.events.SelectProductEvent;
   import com.sulake.habbo.catalog.viewer.widgets.events.SetExtraPurchaseParameterEvent;
   import com.sulake.habbo.catalog.viewer.widgets.events.SetRoomPreviewerStuffDataEvent;
   import com.sulake.habbo.room.IStuffData;
   import com.sulake.habbo.room.object.data.StringArrayStuffData;
   import com.sulake.habbo.window.widgets._SafeCls_6241;
   
   public class UserBadgeSelectorCatalogWidget extends CatalogWidget implements _SafeCls_6184
   {
      
      private static const BADGE_GRID_ITEM_NAME:String = "badgeGridItem";
      
      private var _itemGrid:IItemGridWindow;
      
      private var _gridItemLayout:XML;
      
      private var _catalog:HabboCatalog;
      
      private var _SafeStr_7886:int = -1;
      
      private var _SafeStr_9012:IMessageEvent;
      
      private var _SafeStr_8080:Array;
      
      public function UserBadgeSelectorCatalogWidget(param1:_SafeCls_5986, param2:HabboCatalog)
      {
         super(param1);
         _catalog = param2;
         _SafeStr_8080 = _catalog.getProperty("badge.display.excluded.badgeCodes").split(",");
      }
      
      override public function dispose() : void
      {
         if(_SafeStr_9012)
         {
            _catalog.connection.removeMessageEvent(_SafeStr_9012);
         }
         _catalog = null;
         _SafeStr_8080 = null;
         super.dispose();
      }
      
      override public function init() : Boolean
      {
         _itemGrid = _window.findChildByName("badgeGrid") as IItemGridWindow;
         var _loc1_:XmlAsset = page.viewer.catalog.assets.getAssetByName("badgeGridItem") as XmlAsset;
         _gridItemLayout = _loc1_.content as XML;
         resetBadgeSelectorGrid();
         events.addEventListener("WIDGETS_INITIALIZED",onWidgetsInitialized);
         _SafeStr_9012 = new _SafeCls_688(onUserBadgesUpdated);
         _catalog.connection.addMessageEvent(_SafeStr_9012);
         return true;
      }
      
      private function resetBadgeSelectorGrid() : void
      {
         _itemGrid.destroyGridItems();
         var _loc2_:int = 0;
         for each(var _loc1_ in _catalog.inventory.getAllMyBadgeIds(_SafeStr_8080))
         {
            _itemGrid.addGridItem(createGridItem(_loc1_,_loc2_++));
         }
      }
      
      private function onWidgetsInitialized(param1:CatalogWidgetEvent) : void
      {
         if(page.offers.length == 0)
         {
            return;
         }
         var _loc2_:_SafeCls_5979 = page.offers[0];
         events.dispatchEvent(new CatalogWidgetEvent("CWE_EXTRA_PARAM_REQUIRED_FOR_BUY"));
         events.dispatchEvent(new SelectProductEvent(_loc2_));
      }
      
      protected function createGridItem(param1:String, param2:int) : _SafeCls_5986
      {
         var _loc4_:_SafeCls_5986 = page.viewer.catalog.windowManager.buildFromXML(_gridItemLayout) as _SafeCls_5986;
         var _loc3_:_SafeCls_6241 = _SafeCls_6241(_SafeCls_6062(_loc4_.findChildByName("badgeWidget")).widget);
         _loc3_.type = "normal";
         _loc3_.badgeId = param1;
         _loc4_.id = param2;
         _loc4_.name = "badgeGridItem";
         _loc4_.procedure = badgeGridItemWindowProc;
         return _loc4_;
      }
      
      private function setBadgeGridItemSelectionBg(param1:int, param2:Boolean) : void
      {
         var _loc3_:_SafeCls_5986 = _SafeCls_5986(_itemGrid.getGridItemAt(param1));
         if(_loc3_ != null)
         {
            _SafeCls_6057(_loc3_.findChildByName("bg")).style = param2 ? 0 : 2;
         }
      }
      
      private function getBadgeIdOfGridItem(param1:int) : String
      {
         var _loc3_:_SafeCls_5986 = _SafeCls_5986(_itemGrid.getGridItemAt(param1));
         var _loc2_:_SafeCls_6241 = _SafeCls_6241(_SafeCls_6062(_loc3_.findChildByName("badgeWidget")).widget);
         return _loc2_.badgeId;
      }
      
      private function badgeGridItemWindowProc(param1:_SafeCls_5966, param2:_SafeCls_5959) : void
      {
         if(param1.type != "WME_CLICK")
         {
            return;
         }
         if(param2.name == "badgeGridItem")
         {
            if(_SafeStr_7886 != -1)
            {
               setBadgeGridItemSelectionBg(_SafeStr_7886,false);
            }
            _SafeStr_7886 = param2.id;
            if(_SafeStr_7886 < _catalog.inventory.getAllMyBadgeIds(_SafeStr_8080).length)
            {
               setBadgeGridItemSelectionBg(_SafeStr_7886,true);
               events.dispatchEvent(new SetExtraPurchaseParameterEvent(getBadgeIdOfGridItem(_SafeStr_7886)));
               page.dispatchWidgetEvent(new SetRoomPreviewerStuffDataEvent(getPreviewerStuffData()));
            }
         }
      }
      
      private function getPreviewerStuffData() : IStuffData
      {
         var _loc1_:Array = [];
         _loc1_.push("0");
         _loc1_.push(_catalog.inventory.getAllMyBadgeIds(_SafeStr_8080)[_SafeStr_7886]);
         _loc1_.push("");
         _loc1_.push("");
         var _loc2_:StringArrayStuffData = new StringArrayStuffData();
         _loc2_.setArray(_loc1_);
         return _loc2_;
      }
      
      private function onUserBadgesUpdated(param1:IMessageEvent) : void
      {
         resetBadgeSelectorGrid();
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_688 = "_-4"
 * @identifier _SafeCls_5959 = "_-02Z"
 * @identifier _SafeCls_5966 = "_-YT"
 * @identifier _SafeCls_5979 = "_-s1F"
 * @identifier _SafeCls_5986 = "_-Ru"
 * @identifier _SafeCls_6057 = "_-P1v"
 * @identifier _SafeCls_6062 = "_-I1g"
 * @identifier _SafeCls_6184 = "_-HU"
 * @identifier _SafeCls_6241 = "_-aM"
 * @identifier _SafePkg_689 = "_-S1u"
 * @identifier _SafeStr_7886 = "_-A1i"
 * @identifier _SafeStr_8080 = "_-L2g"
 * @identifier _SafeStr_9012 = "_-ZK"
 */
