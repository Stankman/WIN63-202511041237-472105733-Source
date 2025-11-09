package com.sulake.habbo.ui.widget.infostand
{
   import com.sulake.core.assets.XmlAsset;
   import com.sulake.core.window._SafeCls_5959;
   import com.sulake.core.window.components.IItemListWindow;
   import com.sulake.core.window.components.IRegionWindow;
   import com.sulake.core.window.components._SafeCls_6057;
   import com.sulake.habbo.catalog.IHabboCatalog;
   import com.sulake.habbo.room.object.data._SafeCls_2113;
   import com.sulake.habbo.ui.widget.events.RoomWidgetFurniInfoUpdateEvent;
   
   public class InfoStandCrackableFurniView extends InfoStandFurniView
   {
      
      public function InfoStandCrackableFurniView(param1:InfoStandWidget, param2:String, param3:IHabboCatalog)
      {
         super(param1,param2,param3);
      }
      
      override public function update(param1:RoomWidgetFurniInfoUpdateEvent) : void
      {
         super.update(param1);
         var _loc2_:_SafeCls_2113 = param1.stuffData as _SafeCls_2113;
         showButton("use",true);
         _SafeStr_6556.visible = true;
         setHitsAndTarget(_loc2_.hits,_loc2_.target);
      }
      
      private function setHitsAndTarget(param1:int, param2:int) : void
      {
         var _loc3_:_SafeCls_5959 = _SafeStr_6615.getListItemByName("hits_remaining");
         if(_loc3_ == null)
         {
            return;
         }
         _SafeStr_6541.localizations.registerParameter("infostand.crackable_furni.hits_remaining","hits",String(param1));
         _SafeStr_6541.localizations.registerParameter("infostand.crackable_furni.hits_remaining","target",String(param2));
         _loc3_.visible = true;
         updateWindow();
      }
      
      override protected function createWindow(param1:String) : void
      {
         var _loc4_:XmlAsset = _SafeStr_6541.assets.getAssetByName("crackable_furni_view") as XmlAsset;
         _window = _SafeStr_6541.windowManager.buildFromXML(_loc4_.content as XML) as IItemListWindow;
         if(_window == null)
         {
            throw new Error("Failed to construct window from XML!");
         }
         _SafeStr_6553 = _window.getListItemByName("info_border") as _SafeCls_6057;
         _SafeStr_6556 = _window.getListItemByName("button_list") as IItemListWindow;
         if(_SafeStr_6553 != null)
         {
            _SafeStr_6615 = _SafeStr_6553.findChildByName("infostand_element_list") as IItemListWindow;
         }
         _window.name = param1;
         _SafeStr_6541.mainContainer.addChild(_window);
         var _loc3_:_SafeCls_5959 = _SafeStr_6553.findChildByTag("close");
         if(_loc3_ != null)
         {
            _loc3_.addEventListener("WME_CLICK",onClose);
         }
         if(_SafeStr_6556 != null)
         {
            var _loc5_:int = 0;
            while(0 < _SafeStr_6556.numListItems)
            {
               var _loc2_:_SafeCls_5959 = _SafeStr_6556.getListItemAt(0);
               null.addEventListener("WME_CLICK",onButtonClicked);
               _loc5_++;
            }
         }
         _SafeStr_6789 = _SafeStr_6553.findChildByTag("catalog");
         if(_SafeStr_6789 != null)
         {
            _SafeStr_6789.addEventListener("WME_CLICK",onCatalogButtonClicked);
         }
         _SafeStr_6804 = _SafeStr_6553.findChildByName("rent_button");
         if(_SafeStr_6804 != null)
         {
            _SafeStr_6804.addEventListener("WME_CLICK",onRentButtonClicked);
         }
         _SafeStr_6811 = _SafeStr_6553.findChildByName("extend_button");
         if(_SafeStr_6811 != null)
         {
            _SafeStr_6811.addEventListener("WME_CLICK",onExtendButtonClicked);
         }
         _SafeStr_6791 = _SafeStr_6553.findChildByName("buyout_button");
         if(_SafeStr_6791 != null)
         {
            _SafeStr_6791.addEventListener("WME_CLICK",onBuyoutButtonClicked);
         }
         var _loc6_:IRegionWindow = _SafeStr_6615.getListItemByName("owner_region") as IRegionWindow;
         if(_loc6_ != null)
         {
            _loc6_.addEventListener("WME_CLICK",onOwnerRegion);
            _loc6_.addEventListener("WME_OVER",onOwnerRegion);
            _loc6_.addEventListener("WME_OUT",onOwnerRegion);
         }
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_2113 = "_-fe"
 * @identifier _SafeCls_5959 = "_-02Z"
 * @identifier _SafeCls_6057 = "_-P1v"
 * @identifier _SafeStr_6541 = "_-c1n"
 * @identifier _SafeStr_6553 = "_-F2d"
 * @identifier _SafeStr_6556 = "_-O23"
 * @identifier _SafeStr_6615 = "_-bj"
 * @identifier _SafeStr_6789 = "_-Y1z"
 * @identifier _SafeStr_6791 = "_-WI"
 * @identifier _SafeStr_6804 = "_-T17"
 * @identifier _SafeStr_6811 = "_-g1y"
 */
