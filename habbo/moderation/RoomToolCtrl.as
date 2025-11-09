package com.sulake.habbo.moderation
{
   import _SafePkg_301._SafeCls_2100;
   import _SafePkg_301._SafeCls_2075;
   import _SafePkg_329._SafeCls_848;
   import _SafePkg_329._SafeCls_920;
   import _SafePkg_329._SafeCls_1112;
   import _SafePkg_329._SafeCls_1019;
   import com.sulake.core.runtime._SafeCls_47;
   import com.sulake.core.window._SafeCls_5959;
   import com.sulake.core.window._SafeCls_5986;
   import com.sulake.core.window.components.IItemListWindow;
   import com.sulake.core.window.components.ITextFieldWindow;
   import com.sulake.core.window.components.ITextWindow;
   import com.sulake.core.window.components._SafeCls_6144;
   import com.sulake.core.window.components._SafeCls_6016;
   import com.sulake.core.window.components._SafeCls_5973;
   import com.sulake.core.window.components._SafeCls_6138;
   import com.sulake.core.window.events._SafeCls_5966;
   import com.sulake.core.window.utils._SafeCls_5964;
   
   public class RoomToolCtrl implements _SafeCls_47, ITrackedWindow
   {
      
      private var _main:ModerationManager;
      
      private var _flatId:int;
      
      private var _SafeStr_2158:_SafeCls_2075;
      
      private var _frame:_SafeCls_6138;
      
      private var _SafeStr_2134:IItemListWindow;
      
      private var _disposed:Boolean;
      
      private var _msgSelect:_SafeCls_6144;
      
      private var _SafeStr_7191:ITextFieldWindow;
      
      private var _includeInfo:Boolean = true;
      
      private var _SafeStr_7845:_SafeCls_6016;
      
      private var _SafeStr_8341:_SafeCls_6016;
      
      private var _SafeStr_8672:_SafeCls_6016;
      
      private var _SafeStr_9402:_SafeCls_5986;
      
      public function RoomToolCtrl(param1:ModerationManager, param2:int)
      {
         super();
         _main = param1;
         _flatId = param2;
      }
      
      public static function getLowestPoint(param1:_SafeCls_5986) : int
      {
         var _loc2_:int = 0;
         var _loc4_:_SafeCls_5959 = null;
         _loc2_ = 0;
         while(_loc2_ < param1.numChildren)
         {
            _loc4_ = param1.getChildAt(_loc2_);
            if(_loc4_.visible)
            {
               var _loc3_:int = Math.max(0,_loc4_.y + _loc4_.height);
            }
            _loc2_++;
         }
         return 0;
      }
      
      public static function moveChildrenToColumn(param1:_SafeCls_5986, param2:int, param3:int) : void
      {
         var _loc4_:int = 0;
         var _loc5_:_SafeCls_5959 = null;
         _loc4_ = 0;
         while(_loc4_ < param1.numChildren)
         {
            _loc5_ = param1.getChildAt(_loc4_);
            if(_loc5_ != null && _loc5_.visible && _loc5_.height > 0)
            {
               _loc5_.y = param2;
               param2 += _loc5_.height + param3;
            }
            _loc4_++;
         }
      }
      
      public function get disposed() : Boolean
      {
         return _disposed;
      }
      
      public function show() : void
      {
         _frame = _SafeCls_6138(_main.getXmlWindow("roomtool_frame"));
         var _loc1_:IItemListWindow = _frame.findChildByName("list_cont") as IItemListWindow;
         var _loc2_:_SafeCls_5986 = _loc1_.getListItemByName("room_cont") as _SafeCls_5986;
         _SafeStr_9402 = _loc2_.findChildByName("room_data") as _SafeCls_5986;
         _loc2_.removeChild(_SafeStr_9402);
         _main.messageHandler.addRoomInfoListener(this);
         _main.connection.send(new _SafeCls_848(_flatId));
         _SafeCls_48.log("BEGINNING TO SHOW: " + _flatId);
      }
      
      public function getType() : int
      {
         return 9;
      }
      
      public function getId() : String
      {
         return "" + _flatId;
      }
      
      public function getFrame() : _SafeCls_6138
      {
         return _frame;
      }
      
      private function onClose(param1:_SafeCls_5966, param2:_SafeCls_5959) : void
      {
         if(param1.type != "WME_CLICK")
         {
            return;
         }
         dispose();
      }
      
      public function dispose() : void
      {
         if(_disposed)
         {
            return;
         }
         _disposed = true;
         _main.messageHandler.removeRoomEnterListener(this);
         if(_frame != null)
         {
            _frame.destroy();
            _frame = null;
         }
         if(_SafeStr_2158 != null)
         {
            _SafeStr_2158.dispose();
            _SafeStr_2158 = null;
         }
         _main = null;
         _SafeStr_2134 = null;
         _msgSelect = null;
         _SafeStr_7191 = null;
         _SafeStr_7845 = null;
         _SafeStr_8341 = null;
         _SafeStr_8672 = null;
      }
      
      public function onRoomChange() : void
      {
         setSendButtonState("send_caution_but");
         setSendButtonState("send_message_but");
      }
      
      private function setSendButtonState(param1:String) : void
      {
         var _loc3_:Boolean = _SafeStr_2158 != null && _SafeStr_2158.flatId == _main.currentFlatId;
         var _loc2_:_SafeCls_5973 = _SafeCls_5973(_frame.findChildByName(param1));
         if(_loc3_ && _main.initMsg.roomAlertPermission)
         {
            _loc2_.enable();
         }
         else
         {
            _loc2_.disable();
         }
      }
      
      public function onRoomInfo(param1:_SafeCls_2075) : void
      {
         if(_disposed)
         {
            return;
         }
         _SafeCls_48.log("GOT ROOM INFO: " + param1.flatId + ", " + _flatId);
         if(param1.flatId != _flatId)
         {
            _SafeCls_48.log("NOT THE SAME FLAT: " + param1.flatId + ", " + _flatId);
            return;
         }
         _SafeStr_2158 = param1;
         populate();
         _main.messageHandler.removeRoomInfoListener(this);
         _frame.visible = true;
         _main.messageHandler.addRoomEnterListener(this);
      }
      
      public function populate() : void
      {
         _SafeStr_2134 = IItemListWindow(_frame.findChildByName("list_cont"));
         var _loc1_:_SafeCls_5959 = _frame.findChildByTag("close");
         _loc1_.procedure = onClose;
         _SafeStr_7191 = ITextFieldWindow(_frame.findChildByName("message_input"));
         _SafeStr_7191.procedure = onInputClick;
         _msgSelect = _SafeCls_6144(_frame.findChildByName("msgTemplatesSelect"));
         prepareMsgSelect(_msgSelect);
         _msgSelect.procedure = onSelectTemplate;
         _SafeStr_7845 = _SafeCls_6016(_frame.findChildByName("kick_check"));
         _SafeStr_8341 = _SafeCls_6016(_frame.findChildByName("lock_check"));
         _SafeStr_8672 = _SafeCls_6016(_frame.findChildByName("changename_check"));
         refreshRoomData(_SafeStr_2158.room,"room_cont");
         setTxt("owner_name_txt",_SafeStr_2158.ownerName);
         setTxt("owner_in_room_txt",_SafeStr_2158.ownerInRoom ? "Yes" : "No");
         setTxt("user_count_txt","" + _SafeStr_2158.userCount);
         _frame.findChildByName("enter_room_but").procedure = onEnterRoom;
         _frame.findChildByName("chatlog_but").procedure = onChatlog;
         _frame.findChildByName("edit_in_hk_but").procedure = onEditInHk;
         _frame.findChildByName("send_caution_but").procedure = onSendCaution;
         _frame.findChildByName("send_message_but").procedure = onSendMessage;
         if(!_main.initMsg.roomKickPermission)
         {
            _SafeStr_7845.disable();
         }
         _frame.findChildByName("owner_name_txt").procedure = onOwnerName;
         this.onRoomChange();
      }
      
      private function disposeItemFromList(param1:IItemListWindow, param2:_SafeCls_5959) : void
      {
         var _loc3_:_SafeCls_5959 = param1.removeListItem(param2);
         if(_loc3_ != null)
         {
            _loc3_.dispose();
         }
      }
      
      private function refreshRoomData(param1:_SafeCls_2100, param2:String) : void
      {
         var _loc6_:_SafeCls_5986 = _SafeCls_5986(_SafeStr_2134.getListItemByName(param2));
         var _loc7_:_SafeCls_5986 = _SafeCls_5986(_loc6_.findChildByName("room_data"));
         if(_loc7_ == null)
         {
            _loc7_ = _loc6_.addChild(_SafeStr_9402.clone()) as _SafeCls_5986;
         }
         if(!param1.exists)
         {
            disposeItemFromList(_SafeStr_2134,_loc6_);
            disposeItemFromList(_SafeStr_2134,_SafeStr_2134.getListItemByName("event_spacing"));
            return;
         }
         var _loc4_:ITextWindow = ITextWindow(_loc7_.findChildByName("name"));
         _loc4_.caption = param1.name;
         _loc4_.height = _loc4_.textHeight + 5;
         var _loc3_:ITextWindow = ITextWindow(_loc7_.findChildByName("desc"));
         _loc3_.caption = param1.desc;
         _loc3_.height = _loc3_.textHeight + 5;
         var _loc5_:_SafeCls_5986 = _SafeCls_5986(_loc7_.findChildByName("tags_cont"));
         var _loc8_:ITextWindow = ITextWindow(_loc5_.findChildByName("tags_txt"));
         _loc8_.caption = getTagsAsString(param1.tags);
         _loc8_.height = _loc8_.textHeight + 5;
         _loc5_.height = _loc8_.height;
         if(param1.tags.length < 1)
         {
            _loc7_.removeChild(_loc5_);
         }
         moveChildrenToColumn(_loc7_,_loc4_.y,0);
         _loc7_.height = getLowestPoint(_loc7_);
         _loc6_.height = _loc7_.height + 2 * _loc7_.y;
         _SafeCls_48.log("XXXX: " + _loc6_.height + ", " + _loc7_.height + ", " + _loc4_.height + ", " + _loc3_.height + ", " + _loc5_.height + ", " + _loc8_.height);
      }
      
      private function getTagsAsString(param1:Array) : String
      {
         var _loc3_:* = null;
         var _loc2_:* = "";
         for each(_loc3_ in param1)
         {
            if(_loc2_ == "")
            {
               _loc2_ = _loc3_;
            }
            else
            {
               _loc2_ = _loc2_ + ", " + _loc3_;
            }
         }
         return _loc2_;
      }
      
      private function setTxt(param1:String, param2:String) : void
      {
         var _loc3_:ITextWindow = ITextWindow(_frame.findChildByName(param1));
         _loc3_.text = param2;
      }
      
      private function onOwnerName(param1:_SafeCls_5966, param2:_SafeCls_5959) : void
      {
         if(param1.type != "WME_CLICK")
         {
            return;
         }
         _main.windowTracker.show(new UserInfoFrameCtrl(_main,_SafeStr_2158.ownerId),_frame,false,false,true);
      }
      
      private function onEnterRoom(param1:_SafeCls_5966, param2:_SafeCls_5959) : void
      {
         if(param1.type != "WME_CLICK")
         {
            return;
         }
         _SafeCls_48.log("Enter room clicked");
         _main.goToRoom(_SafeStr_2158.flatId);
      }
      
      private function onChatlog(param1:_SafeCls_5966, param2:_SafeCls_5959) : void
      {
         if(param1.type != "WME_CLICK")
         {
            return;
         }
         _main.windowTracker.show(new ChatlogCtrl(new _SafeCls_920(0,_SafeStr_2158.flatId),_main,4,_SafeStr_2158.flatId),_frame,false,false,true);
      }
      
      private function onEditInHk(param1:_SafeCls_5966, param2:_SafeCls_5959) : void
      {
         if(param1.type != "WME_CLICK")
         {
            return;
         }
         _SafeCls_48.log("Edit in hk clicked");
         _main.openHkPage("roomadmin.url","" + _SafeStr_2158.flatId);
      }
      
      private function onSendCaution(param1:_SafeCls_5966, param2:_SafeCls_5959) : void
      {
         if(param1.type != "WME_CLICK")
         {
            return;
         }
         _SafeCls_48.log("Sending caution...");
         act(true);
      }
      
      private function onSendMessage(param1:_SafeCls_5966, param2:_SafeCls_5959) : void
      {
         if(param1.type != "WME_CLICK")
         {
            return;
         }
         _SafeCls_48.log("Sending message...");
         act(false);
      }
      
      private function act(param1:Boolean) : void
      {
         if(_includeInfo || _SafeStr_7191.text == "")
         {
            _main.windowManager.alert("Alert","You must input a message to the user",0,onAlertClose);
            return;
         }
         var _loc2_:int = determineAction(param1,_SafeStr_7845.isSelected);
         _main.connection.send(new _SafeCls_1019(_loc2_,_SafeStr_7191.text,""));
         if(_SafeStr_8341.isSelected || Boolean(_SafeStr_8672.isSelected) || Boolean(_SafeStr_7845.isSelected))
         {
            _main.connection.send(new _SafeCls_1112(_SafeStr_2158.flatId,_SafeStr_8341.isSelected,_SafeStr_8672.isSelected,_SafeStr_7845.isSelected));
         }
         this.dispose();
      }
      
      private function determineAction(param1:Boolean, param2:Boolean) : int
      {
         if(param2)
         {
            return param1 ? 1 : 4;
         }
         return param1 ? 0 : 3;
      }
      
      private function onInputClick(param1:_SafeCls_5966, param2:_SafeCls_5959) : void
      {
         if(param1.type != "WE_FOCUSED")
         {
            return;
         }
         if(!_includeInfo)
         {
            return;
         }
         _SafeStr_7191.text = "";
         _includeInfo = false;
      }
      
      private function onAlertClose(param1:_SafeCls_5964, param2:_SafeCls_5966) : void
      {
         param1.dispose();
      }
      
      private function prepareMsgSelect(param1:_SafeCls_6144) : void
      {
         _SafeCls_48.log("MSG TEMPLATES: " + _main.initMsg.roomMessageTemplates.length);
         param1.populate(_main.initMsg.roomMessageTemplates);
      }
      
      private function onSelectTemplate(param1:_SafeCls_5966, param2:_SafeCls_5959) : void
      {
         if(param1.type != "WE_SELECTED")
         {
            return;
         }
         var _loc3_:String = _main.initMsg.roomMessageTemplates[_msgSelect.selection];
         if(_loc3_ != null)
         {
            _includeInfo = false;
            _SafeStr_7191.text = _loc3_;
         }
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_47 = "_-cU"
 * @identifier _SafeCls_48 = "_-G2a"
 * @identifier _SafeCls_848 = "_-9D"
 * @identifier _SafeCls_920 = "_-B2f"
 * @identifier _SafeCls_1019 = "_-m1R"
 * @identifier _SafeCls_1112 = "_-IO"
 * @identifier _SafeCls_2075 = "_-Uo"
 * @identifier _SafeCls_2100 = "_-F2z"
 * @identifier _SafeCls_5959 = "_-02Z"
 * @identifier _SafeCls_5964 = "_-H1p"
 * @identifier _SafeCls_5966 = "_-YT"
 * @identifier _SafeCls_5973 = "_-e1d"
 * @identifier _SafeCls_5986 = "_-Ru"
 * @identifier _SafeCls_6016 = "_-U1v"
 * @identifier _SafeCls_6138 = "_-pT"
 * @identifier _SafeCls_6144 = "_-Qo"
 * @identifier _SafePkg_301 = "_-AE"
 * @identifier _SafePkg_329 = "_-vg"
 * @identifier _SafeStr_2134 = "_-q1N"
 * @identifier _SafeStr_2158 = "_-G1A"
 * @identifier _SafeStr_7191 = "_-J16"
 * @identifier _SafeStr_7845 = "_-bD"
 * @identifier _SafeStr_8341 = "_-ar"
 * @identifier _SafeStr_8672 = "_-fK"
 * @identifier _SafeStr_9402 = "_-K2M"
 */
