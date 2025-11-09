package com.sulake.habbo.catalog.viewer.widgets
{
   import _SafePkg_162._SafeCls_2071;
   import com.sulake.core.window._SafeCls_5959;
   import com.sulake.core.window._SafeCls_5986;
   import com.sulake.core.window.components.ILabelWindow;
   import com.sulake.core.window.components._SafeCls_6165;
   import com.sulake.core.window.components._SafeCls_6139;
   import com.sulake.core.window.events.WindowMouseEvent;
   import com.sulake.core.window.events._SafeCls_5966;
   import com.sulake.habbo.catalog.guilds.GuildMembershipsController;
   import com.sulake.habbo.catalog.viewer.Offer;
   import com.sulake.habbo.catalog.viewer.widgets.events.CatalogWidgetEvent;
   import com.sulake.habbo.catalog.viewer.widgets.events.CatalogWidgetGuildSelectedEvent;
   import com.sulake.habbo.catalog.viewer.widgets.events.CatalogWidgetToggleEvent;
   import com.sulake.habbo.catalog.viewer.widgets.events.SetExtraPurchaseParameterEvent;
   import com.sulake.habbo.catalog.viewer.widgets.events.SetRoomPreviewerStuffDataEvent;
   import com.sulake.habbo.room.IStuffData;
   import com.sulake.habbo.room.object.data.StringArrayStuffData;
   import flash.display.BitmapData;
   import flash.geom.Rectangle;
   
   public class GuildSelectorCatalogWidget extends CatalogWidget implements _SafeCls_6184
   {
      
      private static const CATALOG_PAGE_LAYOUT_WIDGET_NAME:String = "guild_selector";
      
      private static const _SafeStr_10404:String = "guild_selector_widget_item";
      
      private static const GUILD_COLORS_BMP_BORDER_COLOR:uint = 0;
      
      private static const GUILD_COLORS_BMP_BORDER_WIDTH:int = 1;
      
      private static const GUILD_COLORS_BMP_HEIGHT:int = 14;
      
      private static const GUILD_COLORS_BMP_WIDTH:int = 21;
      
      private var _SafeStr_6818:_SafeCls_6165;
      
      protected var _SafeStr_7623:GuildMembershipsController;
      
      private var _SafeStr_8888:Array;
      
      private var _SafeStr_8120:_SafeCls_5959;
      
      private var _membersOnlyInfo:_SafeCls_5959;
      
      private var _selection:int = -1;
      
      public function GuildSelectorCatalogWidget(param1:_SafeCls_5986, param2:GuildMembershipsController)
      {
         super(param1);
         _SafeStr_7623 = param2;
      }
      
      override public function dispose() : void
      {
         if(!disposed)
         {
            events.removeEventListener("WIDGETS_INITIALIZED",onWidgetsInitialized);
            page.dispatchWidgetEvent(new CatalogWidgetGuildSelectedEvent(-1,"","",""));
            if(_SafeStr_6818)
            {
               _SafeStr_6818.procedure = null;
               _SafeStr_6818 = null;
            }
            _SafeStr_8120 = null;
            _membersOnlyInfo = null;
            if(_SafeStr_7623)
            {
               _SafeStr_7623.unregisterGuildSelectorWidget(this);
               _SafeStr_7623 = null;
            }
            super.dispose();
         }
      }
      
      override public function init() : Boolean
      {
         if(!super.init())
         {
            return false;
         }
         events.addEventListener("WIDGETS_INITIALIZED",onWidgetsInitialized);
         attachWidgetView("guildSelectorWidget");
         _SafeStr_8120 = window.findChildByName("guild_selector");
         _membersOnlyInfo = window.findChildByName("members_only");
         var _loc1_:_SafeCls_5959 = window.findChildByName("find_groups_button");
         if(_loc1_)
         {
            _loc1_.addEventListener("WME_CLICK",onFindGroups);
         }
         _SafeStr_6818 = _window.findChildByName("guild_selector") as _SafeCls_6165;
         if(_SafeStr_6818)
         {
            _SafeStr_6818.procedure = dropMenuEventProc;
         }
         else
         {
            _SafeCls_48.log("ERROR: Missing \'guild_selector\' itemlist_dropmenu component from page layout xml");
         }
         _SafeStr_8120.visible = false;
         _membersOnlyInfo.visible = false;
         return true;
      }
      
      private function onWidgetsInitialized(param1:CatalogWidgetEvent) : void
      {
         _SafeStr_7623.registerGuildSelectorWidget(this);
         events.dispatchEvent(new CatalogWidgetEvent("CWE_EXTRA_PARAM_REQUIRED_FOR_BUY"));
      }
      
      public function populateAndSelectFavorite(param1:Array) : void
      {
         _SafeStr_8888 = filterGroupMemberships(param1);
         var _loc3_:* = param1.length > 0;
         events.dispatchEvent(new CatalogWidgetToggleEvent("purchaseWidget",_loc3_));
         _SafeStr_8120.visible = _loc3_;
         _membersOnlyInfo.visible = !_loc3_;
         var _loc6_:int = _SafeStr_6818.numMenuItems;
         var _loc4_:int = 0;
         while(0 < _loc6_)
         {
            _SafeStr_6818.removeMenuItemAt(0);
            _loc4_++;
         }
         var _loc5_:int = 0;
         while(0 < _SafeStr_8888.length)
         {
            var _loc7_:_SafeCls_2071 = _SafeStr_8888[0];
            _SafeStr_6818.addMenuItem(createDropmenuItemWindow(null));
            if(null.favourite)
            {
               var _loc2_:int = 0;
            }
            _loc5_++;
         }
         if(_selection == -1)
         {
            if(_SafeStr_6818.numMenuItems > 0)
            {
               _SafeStr_6818.selection = 0;
            }
         }
         else
         {
            _SafeStr_6818.selection = _selection;
         }
      }
      
      protected function filterGroupMemberships(param1:Array) : Array
      {
         return param1;
      }
      
      public function selectFirstOffer() : void
      {
         if(page && page.offers && page.offers.length > 0)
         {
            page.selectOffer(Offer(page.offers[0]).offerId);
         }
      }
      
      private function dropMenuEventProc(param1:_SafeCls_5966, param2:_SafeCls_5959) : void
      {
         var _loc3_:* = param1.type;
         if("WE_SELECTED" === _loc3_)
         {
            selectFromDropList(_SafeStr_6818.selection);
            _selection = _SafeStr_6818.selection;
         }
      }
      
      private function selectFromDropList(param1:int) : void
      {
         if(param1 > -1)
         {
            var _loc2_:_SafeCls_2071 = _SafeStr_8888[param1];
            selectGroup(null);
         }
      }
      
      protected function selectGroup(param1:_SafeCls_2071) : void
      {
         page.dispatchWidgetEvent(new CatalogWidgetGuildSelectedEvent(param1.groupId,param1.primaryColor,param1.secondaryColor,param1.badgeCode));
         page.dispatchWidgetEvent(new SetRoomPreviewerStuffDataEvent(getPreviewerStuffData(param1.groupId,param1.primaryColor,param1.secondaryColor,param1.badgeCode)));
         events.dispatchEvent(new SetExtraPurchaseParameterEvent(param1.groupId.toString()));
      }
      
      private function createGuildColorsBitmap(param1:uint, param2:uint) : BitmapData
      {
         var _loc3_:BitmapData = new BitmapData(21,14,false,0);
         var _loc5_:int = _loc3_.width / 2 + 1;
         var _loc6_:Rectangle = new Rectangle();
         _loc6_.left = 1;
         _loc6_.top = 1;
         _loc6_.right = _loc5_;
         _loc6_.bottom = _loc3_.height - 1;
         var _loc4_:Rectangle = new Rectangle();
         _loc4_.left = _loc5_;
         _loc4_.top = 1;
         _loc4_.right = _loc3_.width - 1;
         _loc4_.bottom = _loc3_.height - 1;
         _loc3_.fillRect(_loc6_,param1);
         _loc3_.fillRect(_loc4_,param2);
         return _loc3_;
      }
      
      private function createDropmenuItemWindow(param1:_SafeCls_2071) : _SafeCls_5959
      {
         var _loc4_:BitmapData = createGuildColorsBitmap(parseInt(param1.primaryColor,16),parseInt(param1.secondaryColor,16));
         var _loc2_:XML = page.viewer.catalog.assets.getAssetByName("guild_selector_widget_item").content as XML;
         var _loc6_:_SafeCls_5986 = page.viewer.catalog.windowManager.buildFromXML(_loc2_) as _SafeCls_5986;
         var _loc3_:_SafeCls_6139 = _loc6_.findChildByName("guild_colors") as _SafeCls_6139;
         var _loc5_:ILabelWindow = _loc6_.findChildByName("guild_name") as ILabelWindow;
         _loc3_.bitmap = _loc4_;
         _loc5_.caption = param1.groupName;
         return _loc6_;
      }
      
      private function onFindGroups(param1:WindowMouseEvent) : void
      {
         if(page && page.viewer && page.viewer.catalog && page.viewer.catalog.navigator)
         {
            page.viewer.catalog.navigator.performGuildBaseSearch();
         }
      }
      
      private function getPreviewerStuffData(param1:uint, param2:String, param3:String, param4:String) : IStuffData
      {
         var _loc5_:Array = [];
         _loc5_.push("0");
         _loc5_.push(param1.toString());
         _loc5_.push(param4);
         _loc5_.push(param2);
         _loc5_.push(param3);
         var _loc6_:StringArrayStuffData = new StringArrayStuffData();
         _loc6_.setArray(_loc5_);
         return _loc6_;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_48 = "_-G2a"
 * @identifier _SafeCls_2071 = "_-L2D"
 * @identifier _SafeCls_5959 = "_-02Z"
 * @identifier _SafeCls_5966 = "_-YT"
 * @identifier _SafeCls_5986 = "_-Ru"
 * @identifier _SafeCls_6139 = "_-b1g"
 * @identifier _SafeCls_6165 = "_-X4"
 * @identifier _SafeCls_6184 = "_-HU"
 * @identifier _SafePkg_162 = "_-529"
 * @identifier _SafeStr_6818 = "_-M1S"
 * @identifier _SafeStr_7623 = "_-W1H"
 * @identifier _SafeStr_8120 = "_-O2a"
 * @identifier _SafeStr_8888 = "_-Y1o"
 * @identifier _SafeStr_10404 = "_-52u"
 */
