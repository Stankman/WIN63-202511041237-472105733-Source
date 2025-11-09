package com.sulake.habbo.navigator
{
   import _SafePkg_166._SafeCls_450;
   import _SafePkg_174._SafeCls_2059;
   import _SafePkg_174._SafeCls_1994;
   import com.sulake.core.window._SafeCls_5959;
   import com.sulake.core.window._SafeCls_5986;
   import com.sulake.core.window.components.IRegionWindow;
   import com.sulake.core.window.components.ITextWindow;
   import com.sulake.core.window.events._SafeCls_5966;
   import com.sulake.habbo.utils.FriendlyTime;
   import com.sulake.habbo.utils._SafeCls_6151;
   
   public class RoomPopupCtrl extends PopupCtrl
   {
      
      private var _details:_SafeCls_5986;
      
      private var _SafeStr_2326:_SafeCls_1994;
      
      private var _SafeStr_7802:TagRenderer;
      
      private var _navigator:_SafeCls_4297;
      
      private var _SafeStr_8281:GuildInfoCtrl;
      
      public function RoomPopupCtrl(param1:_SafeCls_4297, param2:int, param3:int)
      {
         super(HabboNavigator(param1),param2,param3,"grs_guest_room_details_long");
         _navigator = param1;
         _SafeStr_7802 = new TagRenderer(param1,hideInstantly);
         _SafeStr_8281 = new GuildInfoCtrl(_navigator);
      }
      
      public function set room(param1:_SafeCls_1994) : void
      {
         _SafeStr_2326 = param1;
      }
      
      override public function refreshContent(param1:_SafeCls_5986) : void
      {
         if(_details == null)
         {
            _details = _SafeCls_5986(param1.findChildByName("details_container"));
         }
         _details.visible = true;
         _SafeStr_7802.useHashTags = true;
         Util.hideChildren(_details);
         _SafeStr_8281.refresh(_details,_SafeStr_2326);
         refreshRoomName(_details,_SafeStr_2326);
         refreshOwnerName();
         refreshTextWithCaption("roomctg",_details,getRoomCtg(_SafeStr_2326.categoryId));
         refreshRoomDesc(_details,_SafeStr_2326);
         refreshExtraCont();
         refreshEventInfo(_SafeStr_2326);
         refreshRoomSettings();
         refreshInfo(_details,"trading_allowed",_SafeStr_2326.tradeMode == 2);
         refreshInfo(_details,"doormode_doorbell",_SafeStr_2326.doorMode == 1);
         refreshInfo(_details,"doormode_password",_SafeStr_2326.doorMode == 2);
         refreshInfo(_details,"doormode_invisible",_SafeStr_2326.doorMode == 3);
         Util.moveChildrenToColumn(_details,["guild_info","roomname","roomctg_cont","roomowner_cont","roomdesc","extra_cont","doormode_doorbell","doormode_password","doormode_invisible","trading_allowed","eventinfo_cont","roomsettings_cont"],0,0);
         _details.findChildByName("guild_info").x = 2;
         _details.height = Util.getLowestPoint(_details);
      }
      
      private function refreshOwnerName() : void
      {
         var _loc1_:ITextWindow = ITextWindow(_details.findChildByName("roomowner"));
         var _loc2_:IRegionWindow = IRegionWindow(_details.findChildByName("roomowner_cont"));
         _loc2_.procedure = onOwnerName;
         _loc1_.caption = _SafeStr_2326.showOwner ? _SafeStr_2326.ownerName : "";
         _loc2_.visible = _SafeStr_2326.showOwner && _SafeStr_2326.ownerName != "" && _SafeStr_2326.ownerName != "-";
         _SafeCls_6151.setUserInfoState(false,_loc2_);
         Util.layoutChildrenInArea(_loc2_,1000,10,2);
      }
      
      private function refreshRoomSettings() : void
      {
         var _loc2_:IRegionWindow = null;
         var _loc1_:ITextWindow = null;
         _loc2_ = IRegionWindow(_details.findChildByName("roomsettings_cont"));
         _loc1_ = ITextWindow(_details.findChildByName("roomsettings"));
         _loc2_.procedure = onRoomSettings;
         _loc2_.visible = _navigator.sessionData.userId == _SafeStr_2326.ownerId;
         Util.layoutChildrenInArea(_loc2_,1000,10,2);
      }
      
      private function refreshExtraCont() : void
      {
         var _loc1_:_SafeCls_5986 = _SafeCls_5986(_details.findChildByName("extra_cont"));
         Util.hideChildren(_loc1_);
         _SafeStr_7802.refreshTags(_loc1_,_SafeStr_2326.tags);
         if(_SafeStr_2326.score > 0)
         {
            refreshTextWithCaption("rating",_loc1_,"" + _SafeStr_2326.score);
            _loc1_.findChildByName("rating_cont").visible = true;
         }
         if(Util.hasVisibleChildren(_loc1_))
         {
            Util.moveChildrenToColumn(_loc1_,["tags","startedat_cont","rating_cont"],0,3);
            _loc1_.height = Util.getLowestPoint(_loc1_) + 4;
            _loc1_.visible = true;
         }
      }
      
      private function refreshEventInfo(param1:_SafeCls_1994) : void
      {
         if(param1.roomAdName == null || param1.roomAdName.length == 0)
         {
            return;
         }
         var _loc2_:_SafeCls_5986 = _SafeCls_5986(_details.findChildByName("eventinfo_cont"));
         Util.hideChildren(_loc2_);
         var _loc4_:ITextWindow = ITextWindow(_loc2_.findChildByName("eventinfo_name"));
         var _loc7_:ITextWindow = ITextWindow(_loc2_.findChildByName("eventinfo_desc"));
         var _loc3_:ITextWindow = ITextWindow(_loc2_.findChildByName("eventinfo_expirationtime"));
         var _loc6_:ITextWindow = ITextWindow(_loc2_.findChildByName("eventinfo.caption"));
         _loc4_.caption = param1.roomAdName;
         _loc7_.caption = param1.roomAdDescription;
         _loc3_.caption = FriendlyTime.getFriendlyTime(_navigator.localization,param1.roomAdExpiresInMin * 60);
         _loc7_.height = _loc7_.textHeight + 10;
         _loc3_.y = _loc7_.y + _loc7_.height;
         _loc2_.height = _loc4_.height + _loc7_.height + _loc3_.height + 20;
         var _loc5_:_SafeCls_5986 = _loc2_.findChildByName("eventinfo_child_container") as _SafeCls_5986;
         _loc5_.x = _loc6_.textWidth + 5;
         _loc5_.height = Util.getLowestPoint(_loc5_) + 5;
         _loc2_.visible = true;
         _loc6_.visible = true;
         _loc5_.visible = true;
      }
      
      private function refreshRoomName(param1:_SafeCls_5986, param2:_SafeCls_1994) : void
      {
         var _loc3_:ITextWindow = ITextWindow(param1.getChildByName("roomname"));
         _loc3_.visible = true;
         _loc3_.text = param2.roomName;
         _loc3_.height = _loc3_.textHeight + 3;
      }
      
      private function refreshRoomDesc(param1:_SafeCls_5986, param2:_SafeCls_1994) : void
      {
         if(param2.description == "")
         {
            return;
         }
         var _loc4_:ITextWindow = ITextWindow(param1.getChildByName("roomdesc"));
         _loc4_.text = param2.description;
         _loc4_.height = _loc4_.textHeight + 10;
         _loc4_.y = Util.getLowestPoint(param1);
         _loc4_.visible = true;
      }
      
      private function refreshTextWithCaption(param1:String, param2:_SafeCls_5986, param3:String) : void
      {
         var _loc5_:_SafeCls_5986 = _SafeCls_5986(param2.findChildByName(param1 + "_cont"));
         _loc5_.visible = true;
         var _loc6_:ITextWindow = ITextWindow(_loc5_.getChildByName(param1));
         var _loc4_:ITextWindow = ITextWindow(_loc5_.getChildByName(param1 + ".caption"));
         _loc6_.text = param3;
         Util.moveChildrenToRow(_loc5_,[param1 + ".caption",param1],_loc4_.x,0,2);
      }
      
      private function refreshInfo(param1:_SafeCls_5986, param2:String, param3:Boolean) : void
      {
         if(!param3)
         {
            return;
         }
         var _loc4_:_SafeCls_5986 = _SafeCls_5986(param1.findChildByName(param2));
         _loc4_.visible = true;
         navigator.refreshButton(_loc4_,param2,true,null,0);
      }
      
      private function getEventCtg(param1:int) : String
      {
         var _loc3_:String = "roomevent_type_" + param1;
         var _loc2_:String = navigator.getText(_loc3_);
         return _loc2_ == null ? "" : _loc2_;
      }
      
      private function getRoomCtg(param1:int) : String
      {
         for each(var _loc2_ in navigator.data.allCategories)
         {
            if(_loc2_.nodeId == param1)
            {
               return _loc2_.nodeName;
            }
         }
         return "";
      }
      
      private function onOwnerName(param1:_SafeCls_5966, param2:_SafeCls_5959) : void
      {
         _SafeCls_6151.onEntry(param1,param2);
         if(param1.type == "WME_CLICK")
         {
            _navigator.trackGoogle("extendedProfile","navigator_roomPopup");
            _navigator.send(new _SafeCls_450(_SafeStr_2326.ownerId));
            this.hideInstantly();
         }
      }
      
      private function onRoomSettings(param1:_SafeCls_5966, param2:_SafeCls_5959) : void
      {
         if(param1.type == "WME_CLICK")
         {
            _navigator.trackGoogle("roomInfo","editRoomSettings");
            _navigator.roomSettingsCtrl.startRoomSettingsEditFromNavigator(_SafeStr_2326.flatId,_SafeStr_2326.habboGroupId);
            this.hideInstantly();
         }
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_450 = "_-PF"
 * @identifier _SafeCls_1994 = "_-I17"
 * @identifier _SafeCls_2059 = "_-Dq"
 * @identifier _SafeCls_4297 = "_-AX"
 * @identifier _SafeCls_5959 = "_-02Z"
 * @identifier _SafeCls_5966 = "_-YT"
 * @identifier _SafeCls_5986 = "_-Ru"
 * @identifier _SafeCls_6151 = "_-D15"
 * @identifier _SafePkg_166 = "_-71J"
 * @identifier _SafePkg_174 = "_-y1E"
 * @identifier _SafeStr_2326 = "_-22T"
 * @identifier _SafeStr_7802 = "_-oK"
 * @identifier _SafeStr_8281 = "_-X13"
 */
