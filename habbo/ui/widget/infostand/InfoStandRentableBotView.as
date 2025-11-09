package com.sulake.habbo.ui.widget.infostand
{
   import _SafePkg_184._SafeCls_409;
   import com.sulake.core.assets.XmlAsset;
   import com.sulake.core.window._SafeCls_5959;
   import com.sulake.core.window._SafeCls_5986;
   import com.sulake.core.window.components.IItemListWindow;
   import com.sulake.core.window.components.ITextWindow;
   import com.sulake.core.window.components._SafeCls_6062;
   import com.sulake.core.window.components._SafeCls_6057;
   import com.sulake.core.window.events.WindowMouseEvent;
   import com.sulake.core.window.events._SafeCls_5966;
   import com.sulake.habbo.catalog.IHabboCatalog;
   import com.sulake.habbo.tracking.HabboTracking;
   import com.sulake.habbo.tracking._SafeCls_4304;
   import com.sulake.habbo.ui.widget.events.RoomWidgetRentableBotInfoUpdateEvent;
   import com.sulake.habbo.window.widgets._SafeCls_6167;
   import com.sulake.habbo.window.widgets._SafeCls_6241;
   import flash.display.BitmapData;
   import flash.geom.Rectangle;
   
   public class InfoStandRentableBotView
   {
      
      private static const STATUS_BAR_WIDTH:int = 162;
      
      private static const STATUS_BAR_HEIGHT:int = 16;
      
      private static const ITEM_SPACER:int = 5;
      
      private static const STATUS_BAR_HIGHLIGHT_HEIGHT:int = 4;
      
      private static const STATUS_BAR_BORDER_COLOR:uint = 14342874;
      
      private static const STATUS_BAR_BG_COLOR:uint = 3815994;
      
      private static const STATUS_BAR_EXPIRE_HIGHLIGHT_COLOR:uint = 2085362;
      
      private static const STATUS_BAR_EXPIRE_CONTENT_COLOR:uint = 39616;
      
      private static const FIELD_NAME:String = "name_text";
      
      private static const FIELD_DESCRIPTION:String = "description_text";
      
      private static const FIELD_HAND_ITEM:String = "handitem_text";
      
      private static const FIELD_OWNER:String = "owner_text";
      
      private static const FIELD_EXPIRE_TIME:String = "expire_time_left";
      
      private static const FIELD_EXPIRE_HEADER:String = "expire_time_info";
      
      private static const _SafeStr_11007:String = "handitem_spacer";
      
      private static const BUTTONS_MAX_WIDTH:int = 250;
      
      private static const BUTTON_HEIGHT:int = 25;
      
      private static const BUTTON_MARGIN:int = 5;
      
      private var _catalog:IHabboCatalog;
      
      private var _habboTracking:_SafeCls_4304;
      
      private var _SafeStr_6541:InfoStandWidget;
      
      private var _window:IItemListWindow;
      
      private var _SafeStr_6553:_SafeCls_6057;
      
      private var _buttonsContainer:_SafeCls_5986;
      
      private var _SafeStr_6615:IItemListWindow;
      
      private var _SafeStr_2649:String;
      
      private var _SafeStr_2526:int;
      
      private var _disposed:Boolean;
      
      public function InfoStandRentableBotView(param1:InfoStandWidget, param2:String, param3:IHabboCatalog)
      {
         super();
         _SafeStr_6541 = param1;
         _catalog = param3;
         _habboTracking = HabboTracking.getInstance();
         createWindow(param2);
      }
      
      public function dispose() : void
      {
         _SafeStr_6541 = null;
         _catalog = null;
         _habboTracking = null;
         _SafeStr_6553 = null;
         _buttonsContainer = null;
         _SafeStr_6615 = null;
         if(_window)
         {
            _window.dispose();
         }
         _window = null;
         _disposed = true;
      }
      
      public function get window() : IItemListWindow
      {
         return _window;
      }
      
      private function updateWindow() : void
      {
         if(_SafeStr_6615 == null || _SafeStr_6553 == null || _buttonsContainer == null)
         {
            return;
         }
         _buttonsContainer.width = _buttonsContainer.width;
         _buttonsContainer.visible = _buttonsContainer.width > 0;
         _SafeStr_6615.height = _SafeStr_6615.scrollableRegion.height;
         _SafeStr_6553.height = _SafeStr_6615.height + 20;
         _window.width = Math.max(_SafeStr_6553.width,_buttonsContainer.width);
         _window.height = _window.scrollableRegion.height;
         if(_SafeStr_6553.width < _buttonsContainer.width)
         {
            _SafeStr_6553.x = _window.width - _SafeStr_6553.width;
            _buttonsContainer.x = 0;
         }
         else
         {
            _buttonsContainer.x = _window.width - _buttonsContainer.width;
            _SafeStr_6553.x = 0;
         }
         _SafeStr_6541.refreshContainer();
      }
      
      public function update(param1:RoomWidgetRentableBotInfoUpdateEvent) : void
      {
         _SafeStr_2526 = param1.webID;
         setFieldText("name_text",true,param1.name);
         setFieldText("description_text",true,param1.motto);
         if(param1.ownerId > -1)
         {
            _SafeStr_6541.localizations.registerParameter("infostand.text.botowner","name",param1.ownerName);
            setFieldText("owner_text",true,_SafeStr_6541.localizations.getLocalization("infostand.text.botowner"));
         }
         else
         {
            setFieldText("owner_text",false,"");
         }
         updateRentExpireField();
         setCarryItem(param1.carryItem);
         var _loc2_:Array = param1.badges;
         setBadge(_loc2_ && _loc2_.length > 0 ? _loc2_[0] : null);
         setFigure(param1.figure);
         showButton("whisper",false);
         showButton("ignore",false);
         showButton("unignore",false);
         showButton("pick",param1.ownerId > -1 && (param1.amIOwner || param1.amIAnyRoomController));
         updateWindow();
      }
      
      private function updateRentExpireField() : void
      {
         setFieldText("expire_time_left",false,"N/A");
         setFieldText("expire_time_info",false,"");
      }
      
      public function setCarryItem(param1:int) : void
      {
         var _loc2_:String = null;
         var _loc6_:ITextWindow = _SafeStr_6615.getListItemByName("handitem_text") as ITextWindow;
         var _loc3_:_SafeCls_5986 = _SafeStr_6615.getListItemByName("handitem_spacer") as _SafeCls_5986;
         if(_loc6_ == null || _loc3_ == null)
         {
            return;
         }
         if(param1 > 0 && param1 < 999999)
         {
            _loc2_ = _SafeStr_6541.localizations.getLocalization("handitem" + param1,"handitem" + param1);
            _SafeStr_6541.localizations.registerParameter("infostand.text.handitem","item",_loc2_);
         }
         _loc6_.height = _loc6_.textHeight + 5;
         var _loc4_:Boolean = Boolean(_loc6_.visible);
         var _loc5_:Boolean = param1 > 0 && param1 < 999999;
         _loc6_.visible = _loc5_;
         _loc3_.visible = _loc5_;
         if(_loc5_ != _loc4_)
         {
            _SafeStr_6615.arrangeListItems();
         }
         updateWindow();
      }
      
      private function createPercentageBar(param1:int, param2:int, param3:uint, param4:uint) : BitmapData
      {
         param2 = Math.max(param2,1);
         param1 = Math.max(param1,0);
         if(param1 > param2)
         {
            param1 = param2;
         }
         var _loc10_:Number = param1 / param2;
         var _loc7_:BitmapData = new BitmapData(162,16,false);
         _loc7_.fillRect(new Rectangle(0,0,_loc7_.width,_loc7_.height),14342874);
         var _loc8_:Rectangle = new Rectangle(1,1,_loc7_.width - 1 * 2,_loc7_.height - 1 * 2);
         _loc7_.fillRect(_loc8_,3815994);
         var _loc6_:Rectangle = new Rectangle(1,1 + 4,_loc7_.width - 1 * 2,_loc7_.height - 1 * 2 - 4);
         _loc6_.width = _loc10_ * _loc6_.width;
         _loc7_.fillRect(_loc6_,param3);
         var _loc5_:Rectangle = new Rectangle(1,1,_loc7_.width - 1 * 2,4);
         _loc5_.width = _loc10_ * _loc5_.width;
         _loc7_.fillRect(_loc5_,param4);
         return _loc7_;
      }
      
      private function createWindow(param1:String) : void
      {
         var _loc5_:XmlAsset = _SafeStr_6541.assets.getAssetByName("rentable_bot_view") as XmlAsset;
         _window = _SafeStr_6541.windowManager.buildFromXML(_loc5_.content as XML) as IItemListWindow;
         if(_window == null)
         {
            throw new Error("Failed to construct window from XML!");
         }
         _SafeStr_6553 = _window.getListItemByName("info_border") as _SafeCls_6057;
         if(_SafeStr_6553 != null)
         {
            _SafeStr_6615 = _SafeStr_6553.findChildByName("infostand_element_list") as IItemListWindow;
         }
         _window.name = param1;
         _SafeStr_6541.mainContainer.addChild(_window);
         var _loc4_:_SafeCls_5959 = _SafeStr_6553.findChildByTag("close");
         if(_loc4_ != null)
         {
            _loc4_.addEventListener("WME_CLICK",onClose);
         }
         _buttonsContainer = _window.getListItemByName("button_list") as _SafeCls_5986;
         if(_buttonsContainer == null)
         {
            return;
         }
         var _loc3_:Array = [];
         _buttonsContainer.groupChildrenWithTag("CMD_BUTTON",_loc3_,-1);
         for each(var _loc2_ in _loc3_)
         {
            _loc2_.addEventListener("WME_CLICK",onButtonClicked);
         }
         for each(var _loc6_ in _loc3_)
         {
            if(_loc6_.parent)
            {
               _loc6_.parent.width = _loc6_.width;
            }
            _loc6_.addEventListener("WE_RESIZED",onButtonResized);
         }
      }
      
      private function setFieldText(param1:String, param2:Boolean, param3:String) : void
      {
         var _loc5_:_SafeCls_5986 = null;
         if(_SafeStr_6615 == null)
         {
            return;
         }
         var _loc4_:ITextWindow = _SafeStr_6615.getListItemByName(param1) as ITextWindow;
         if(_loc4_ == null)
         {
            _loc5_ = _SafeStr_6615.getListItemByName("description_container") as _SafeCls_5986;
            if(_loc5_ == null)
            {
               return;
            }
            _loc4_ = _loc5_.findChildByName(param1) as ITextWindow;
            if(!_loc4_)
            {
               return;
            }
         }
         _loc4_.text = param3;
         _loc4_.visible = param2;
      }
      
      private function setFigure(param1:String) : void
      {
         var _loc2_:_SafeCls_6167 = _SafeCls_6062(_SafeStr_6553.findChildByName("avatar_image")).widget as _SafeCls_6167;
         _loc2_.figure = param1;
      }
      
      private function setBadge(param1:String) : void
      {
         var _loc2_:_SafeCls_6241 = _SafeCls_6062(_SafeStr_6553.findChildByName("badge")).widget as _SafeCls_6241;
         _loc2_.badgeId = param1;
      }
      
      protected function onButtonClicked(param1:WindowMouseEvent) : void
      {
         if(param1.target.name == "pick")
         {
            _SafeStr_6541.handler.container.connection.send(new _SafeCls_409(_SafeStr_2526));
         }
      }
      
      private function onClose(param1:WindowMouseEvent) : void
      {
         _SafeStr_6541.close();
      }
      
      protected function showButton(param1:String, param2:Boolean) : void
      {
         if(_buttonsContainer == null)
         {
            return;
         }
         var _loc3_:_SafeCls_5959 = _buttonsContainer.getChildByName(param1);
         if(_loc3_ != null)
         {
            _loc3_.visible = param2;
            arrangeButtons();
         }
      }
      
      protected function onButtonResized(param1:_SafeCls_5966) : void
      {
         var _loc2_:_SafeCls_5959 = param1.window.parent;
         if(_loc2_ && _loc2_.tags.indexOf("CMD_BUTTON_REGION") > -1)
         {
            _loc2_.width = param1.window.width;
         }
      }
      
      private function arrangeButtons() : void
      {
         _buttonsContainer.width = 250;
         var _loc2_:Array = [];
         _buttonsContainer.groupChildrenWithTag("CMD_BUTTON_REGION",_loc2_,-1);
         for each(var _loc4_ in _loc2_)
         {
            if(_loc4_.visible)
            {
               if(250 - _loc4_.width < 0)
               {
                  var _loc1_:int = 250;
                  var _loc3_:int = 0 + (25 + 5);
               }
               _loc4_.x = 250 - _loc4_.width;
               _loc4_.y = 0;
               _loc1_ = _loc4_.x - 5;
            }
         }
         _buttonsContainer.height = 0 + 25;
         updateWindow();
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_409 = "_-42R"
 * @identifier _SafeCls_4304 = "_-SA"
 * @identifier _SafeCls_5959 = "_-02Z"
 * @identifier _SafeCls_5966 = "_-YT"
 * @identifier _SafeCls_5986 = "_-Ru"
 * @identifier _SafeCls_6057 = "_-P1v"
 * @identifier _SafeCls_6062 = "_-I1g"
 * @identifier _SafeCls_6167 = "_-AY"
 * @identifier _SafeCls_6241 = "_-aM"
 * @identifier _SafePkg_184 = "_-M1C"
 * @identifier _SafeStr_2526 = "_-gz"
 * @identifier _SafeStr_2649 = "_-vB"
 * @identifier _SafeStr_6541 = "_-c1n"
 * @identifier _SafeStr_6553 = "_-F2d"
 * @identifier _SafeStr_6615 = "_-bj"
 * @identifier _SafeStr_11007 = "_-7V"
 */
