package com.sulake.habbo.navigator.mainview
{
   import _SafePkg_174._SafeCls_1994;
   import _SafePkg_156._SafeCls_1196;
   import com.sulake.core.window._SafeCls_5959;
   import com.sulake.core.window._SafeCls_5986;
   import com.sulake.core.window.components.ITextWindow;
   import com.sulake.core.window.events._SafeCls_5966;
   import com.sulake.habbo.navigator.HabboNavigator;
   import com.sulake.habbo.navigator.Util;
   
   public class RoomAdListCtrl extends GuestRoomListCtrl
   {
      
      public function RoomAdListCtrl(param1:HabboNavigator, param2:int, param3:Boolean)
      {
         super(param1,param2,param3);
      }
      
      override protected function getListEntry(param1:int) : _SafeCls_5986
      {
         var _loc2_:_SafeCls_5986 = _SafeCls_5986(_navigator.getXmlWindow("grs_room_ads_details_phase_one"));
         _loc2_.background = true;
         _loc2_.addEventListener("WME_MOVE",onMouseMove);
         _loc2_.addEventListener("WME_OVER",onMouseOver);
         _loc2_.addEventListener("WME_OUT",onMouseOut);
         _loc2_.addEventListener("WME_CLICK",onMouseClick);
         _loc2_.setParamFlag(1,true);
         _loc2_.setParamFlag(128,true);
         _loc2_.color = getBgColor(param1);
         _loc2_.tags.push(param1);
         return _loc2_;
      }
      
      override protected function refreshEntryDetails(param1:_SafeCls_5986, param2:_SafeCls_1994) : void
      {
         param1.visible = true;
         var _loc3_:ITextWindow = ITextWindow(param1.getChildByName("adname"));
         _loc3_.visible = true;
         Util.cutTextToWidth(_loc3_,param2.roomAdName,param1.width);
         _navigator.refreshButton(param1,"doormode_doorbell_small",param2.doorMode == 1,null,0);
         _navigator.refreshButton(param1,"doormode_password_small",param2.doorMode == 2,null,0);
         _navigator.refreshButton(param1,"doormode_invisible_small",param2.doorMode == 3,null,0);
         _SafeStr_7903.refreshUserCount(param2.maxUserCount,param1,param2.userCount,"${navigator.usercounttooltip.users}",308,2);
      }
      
      private function getRoomAt(param1:int) : _SafeCls_1994
      {
         return getRooms()[param1];
      }
      
      override protected function onMouseClick(param1:_SafeCls_5966) : void
      {
         var _loc4_:_SafeCls_5959 = param1.target;
         var _loc3_:int = int(_loc4_.tags[0]);
         var _loc2_:_SafeCls_1994 = getRoomAt(_loc3_);
         if(_navigator)
         {
            _navigator.send(new _SafeCls_1196(_loc2_.flatId,_loc2_.roomAdName,_loc2_.roomAdExpiresInMin));
         }
         super.onMouseClick(param1);
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_1196 = "_-C7"
 * @identifier _SafeCls_1994 = "_-I17"
 * @identifier _SafeCls_5959 = "_-02Z"
 * @identifier _SafeCls_5966 = "_-YT"
 * @identifier _SafeCls_5986 = "_-Ru"
 * @identifier _SafePkg_156 = "_-y1G"
 * @identifier _SafePkg_174 = "_-y1E"
 * @identifier _SafeStr_7903 = "_-GJ"
 */
