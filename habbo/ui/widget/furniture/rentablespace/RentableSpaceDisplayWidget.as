package com.sulake.habbo.ui.widget.furniture.rentablespace
{
   import com.sulake.core.assets._SafeCls_55;
   import com.sulake.core.window._SafeCls_5959;
   import com.sulake.core.window._SafeCls_5986;
   import com.sulake.core.window.components.IItemListWindow;
   import com.sulake.core.window.events._SafeCls_5966;
   import com.sulake.habbo.localization._SafeCls_52;
   import com.sulake.habbo.ui.IRoomWidgetHandler;
   import com.sulake.habbo.ui.handler._SafeCls_6187;
   import com.sulake.habbo.ui.widget.RoomWidgetBase;
   import com.sulake.habbo.utils.FriendlyTime;
   import com.sulake.habbo.window._SafeCls_4295;
   import com.sulake.room.object.IRoomObject;
   import flash.utils.Dictionary;
   
   public class RentableSpaceDisplayWidget extends RoomWidgetBase
   {
      
      private static var _SafeStr_6928:Dictionary = new Dictionary();
      
      _SafeStr_6928[100] = "${rentablespace.widget.error_reason_already_rented}";
      _SafeStr_6928[101] = "${rentablespace.widget.error_reason_not_rented}";
      _SafeStr_6928[102] = "${rentablespace.widget.error_reason_not_rented_by_you}";
      _SafeStr_6928[103] = "${rentablespace.widget.error_reason_can_rent_only_one_space}";
      _SafeStr_6928[200] = "${rentablespace.widget.error_reason_not_enough_credits}";
      _SafeStr_6928[201] = "${rentablespace.widget.error_reason_not_enough_duckets}";
      _SafeStr_6928[202] = "${rentablespace.widget.error_reason_no_permission}";
      _SafeStr_6928[203] = "${rentablespace.widget.error_reason_no_habboclub}";
      _SafeStr_6928[300] = "${rentablespace.widget.error_reason_disabled}";
      _SafeStr_6928[400] = "${rentablespace.widget.error_reason_generic}";
      
      private var _window:_SafeCls_5986;
      
      private var _roomObject:IRoomObject;
      
      public function RentableSpaceDisplayWidget(param1:IRoomWidgetHandler, param2:_SafeCls_4295, param3:_SafeCls_55, param4:_SafeCls_52)
      {
         super(param1,param2,param3,param4);
         ownHandler.widget = this;
      }
      
      private function get ownHandler() : _SafeCls_6187
      {
         return _SafeStr_6562 as _SafeCls_6187;
      }
      
      public function hide(param1:IRoomObject) : void
      {
         if(_roomObject != param1)
         {
            return;
         }
         if(_window != null)
         {
            _window.dispose();
            _window = null;
         }
         _roomObject = null;
      }
      
      override public function dispose() : void
      {
         if(disposed)
         {
            return;
         }
         hide(_roomObject);
         super.dispose();
      }
      
      override public function get mainWindow() : _SafeCls_5959
      {
         return _window;
      }
      
      public function show(param1:IRoomObject) : void
      {
         _roomObject = param1;
         updateWidgetState();
      }
      
      private function createWindow() : void
      {
         if(_window != null)
         {
            return;
         }
         _window = windowManager.buildFromXML(XML(assets.getAssetByName("rentablespace_xml").content)) as _SafeCls_5986;
         _window.procedure = windowProcedure;
         _window.center();
         _window.findChildByName("rent_button").disable();
         _window.findChildByName("rented_view").visible = false;
         _window.findChildByName("error_view").visible = false;
      }
      
      private function windowProcedure(param1:_SafeCls_5966, param2:_SafeCls_5959) : void
      {
         var _loc3_:* = param1.type;
         if("WME_CLICK" === _loc3_)
         {
            switch(param2.name)
            {
               case "header_button_close":
               case "error_button_close":
                  hide(_roomObject);
                  break;
               case "rent_button":
                  ownHandler.rentSpace(_roomObject.getId());
                  break;
               case "cancel_rent_button":
                  ownHandler.cancelRent(_roomObject.getId());
            }
         }
      }
      
      public function updateWidgetState() : void
      {
         if(_roomObject == null)
         {
            return;
         }
         ownHandler.getRentableSpaceStatus(_roomObject.getId());
      }
      
      public function populateRentInfo(param1:Boolean, param2:Boolean, param3:int, param4:int, param5:String, param6:int, param7:int) : void
      {
         var _loc8_:* = false;
         if(_roomObject == null)
         {
            return;
         }
         createWindow();
         if(param1)
         {
            _window.findChildByName("rent_view").visible = false;
            _window.findChildByName("error_view").visible = false;
            _window.findChildByName("rented_view").visible = true;
            _window.findChildByName("renter_name").caption = param5;
            _window.findChildByName("time_remaining_label").caption = FriendlyTime.getFriendlyTime(ownHandler.container.localization,param6);
            _window.findChildByName("cancel_rent_button").visible = ownHandler.container.isOwnerOfFurniture(_roomObject) || ownHandler.container.sessionDataManager.hasSecurity(5);
            IItemListWindow(_window.findChildByName("rented_view")).arrangeListItems();
         }
         else
         {
            _window.findChildByName("rented_view").visible = false;
            _window.findChildByName("error_view").visible = false;
            _window.findChildByName("rent_view").visible = true;
            _window.findChildByName("price_label").caption = param7.toString() + " x";
            _loc8_ = param7 <= ownHandler.getUsersCreditAmount();
            if(!param2)
            {
               _window.findChildByName("cant_rent_error").caption = _SafeStr_6928[param3];
            }
            else if(!_loc8_)
            {
               _window.findChildByName("cant_rent_error").caption = _SafeStr_6928[200];
            }
            else
            {
               _window.findChildByName("cant_rent_error").visible = false;
               _window.findChildByName("rent_button").enable();
            }
            IItemListWindow(_window.findChildByName("rent_view")).arrangeListItems();
         }
         if(!_window.visible)
         {
            _window.visible = true;
         }
      }
      
      public function showErrorView(param1:int) : void
      {
         _window.findChildByName("rent_view").visible = false;
         _window.findChildByName("rented_view").visible = false;
         _window.findChildByName("error_view").visible = true;
         _window.findChildByName("error_message").caption = _SafeStr_6928[param1];
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_52 = "_-L2w"
 * @identifier _SafeCls_55 = "_-92x"
 * @identifier _SafeCls_4295 = "_-Ri"
 * @identifier _SafeCls_5959 = "_-02Z"
 * @identifier _SafeCls_5966 = "_-YT"
 * @identifier _SafeCls_5986 = "_-Ru"
 * @identifier _SafeCls_6187 = "_-3t"
 * @identifier _SafeStr_6562 = "_-61m"
 * @identifier _SafeStr_6928 = "_-U1O"
 */
