package com.sulake.habbo.friendbar.onBoardingHcSteps
{
   import _SafePkg_1492._SafeCls_1783;
   import _SafePkg_416._SafeCls_862;
   import _SafePkg_156._SafeCls_1195;
   import _SafePkg_275._SafeCls_1068;
   import com.sulake.core.communication.messages.IMessageEvent;
   import com.sulake.core.runtime._SafeCls_47;
   import com.sulake.habbo.friendbar.onBoardingHc.OnBoardingHcFlow;
   import flash.display.Bitmap;
   import flash.display.DisplayObject;
   import flash.display.Loader;
   import flash.display.Sprite;
   import flash.events.Event;
   import flash.geom.Rectangle;
   import flash.net.URLRequest;
   import flash.text.TextField;
   import onBoardingHcUi.Button;
   import onBoardingHcUi.ColouredButton;
   import onBoardingHcUi.LoaderUI;
   
   public class RoomPicker implements _SafeCls_47
   {
      
      private static const room_image_border_png:Class = room_image_border_new_png$6646f45ed281a765bd98eacf07da028a2060407454;
      
      private static const room_selected_icon_png:Class = icon_yes_png$967ba2d0e8e2155576d701fbafc3cf571583745942;
      
      private var _SafeStr_8664:Array = [];
      
      private var _numOfRooms:int;
      
      private var _newUserFlow:OnBoardingHcFlow;
      
      private var _container:Sprite;
      
      private var _SafeStr_7769:Sprite;
      
      private var _SafeStr_8333:int = 1;
      
      private var _SafeStr_8201:Array;
      
      private var _SafeStr_7885:TextField;
      
      private var _roomName:TextField;
      
      private var _SafeStr_8930:Button;
      
      private var _roomImageContainers:Array = [];
      
      private var _SafeStr_3635:Bitmap;
      
      private var _SafeStr_8106:int = 0;
      
      private var _SafeStr_3818:int = 30;
      
      private var _SafeStr_9749:IMessageEvent;
      
      public function RoomPicker(param1:OnBoardingHcFlow, param2:Sprite)
      {
         super();
         _newUserFlow = param1;
         _container = param2;
         _SafeStr_9749 = param1.communicationManager.addHabboConnectionMessageEvent(new _SafeCls_862(onSelectInitialRoomResponse));
      }
      
      private static function get galleryUrl() : String
      {
         return "https://images.habbo.com/c_images/nux/";
      }
      
      private function onSelectInitialRoomResponse(param1:_SafeCls_862) : void
      {
         if(param1 == null)
         {
            return;
         }
         var _loc2_:_SafeCls_1783 = param1.getParser();
         if(_loc2_ == null)
         {
            return;
         }
         if(_loc2_.roomId > 0)
         {
            _newUserFlow.communicationManager.connection.send(new _SafeCls_1195(_loc2_.roomId));
         }
         _newUserFlow.roomPickingCompleted();
      }
      
      public function fetchThumbnails() : void
      {
         _SafeStr_8201 = _newUserFlow.getProperty("new.user.flow.roomTypes","10,11,12").split(",");
         _numOfRooms = _SafeStr_8201.length;
         var _loc3_:int = 0;
         while(0 < _numOfRooms)
         {
            var _loc1_:Loader = new Loader();
            var _loc2_:URLRequest = new URLRequest(galleryUrl + "nux_room_" + _SafeStr_8201[0] + "_round.png");
            null.load(null);
            null.contentLoaderInfo.addEventListener("complete",roomImageLoadCompleteHandler);
            _SafeStr_8664.push(null);
            _loc3_++;
         }
      }
      
      public function init() : void
      {
         if(_SafeStr_8201 == null)
         {
            fetchThumbnails();
         }
      }
      
      public function initView() : void
      {
         var _loc6_:int = 0;
         var _loc3_:Sprite = null;
         var _loc1_:Loader = null;
         var _loc2_:int = 0;
         var _loc5_:TextField = LoaderUI.createTextField("headerText",24,8309486,false,true,false,false);
         _loc5_.width = 500;
         _loc5_.thickness = 50;
         _container.addChild(_loc5_);
         _loc5_.htmlText = _newUserFlow.getLocalization("onboarding.room.information","Choose your first room. This room gets you started. You can create more free rooms later, if you like.");
         _loc5_.multiline = true;
         _loc5_.x = 25;
         _loc5_.y = -70;
         _loc6_ = 0;
         while(_loc6_ < _numOfRooms)
         {
            _loc3_ = new Sprite();
            _loc1_ = _SafeStr_8664[_loc6_] as Loader;
            if(_loc1_ != null)
            {
               _loc3_.addChild(_loc1_);
            }
            _container.addChild(_loc3_);
            _roomImageContainers.push(_loc3_);
            _loc3_.name = String(_loc6_ + 1);
            _loc3_.addEventListener("click",onRoomClick);
            _loc2_ = (_loc6_ + 1) * _SafeStr_3818 + _loc6_ * 280;
            _loc3_.x = _loc2_;
            _loc3_.y = 10;
            _loc6_++;
         }
         _SafeStr_7769 = new Sprite();
         _container.addChild(_SafeStr_7769);
         _SafeStr_8930 = new ColouredButton("gfreen",_newUserFlow.getLocalization("room.select","Select"),new Rectangle(0,0,0,40),true,onButtonSelect);
         var _loc7_:Bitmap = LoaderUI.createBalloon(640,100,0,false,995918,"none");
         _SafeStr_7769.addChild(_loc7_);
         _loc7_.x = _SafeStr_3818;
         LoaderUI.lineUpVertically(_loc3_,20,_loc7_);
         var _loc4_:Sprite = new Sprite();
         _loc4_.addChild(_SafeStr_8930);
         _container.addChild(_loc4_);
         _loc4_.x = 725;
         _loc4_.y = 360;
         if(!_SafeStr_7885)
         {
            _SafeStr_7885 = LoaderUI.createTextField(_newUserFlow.getLocalization("receptionist.start.title","Hiya!"),18,8309486,false);
            _roomName = LoaderUI.createTextField(_newUserFlow.getLocalization("onboarding.hint.hc","Room name"),20,16777215,false,true,false,false);
            _roomName.width = 260;
            _roomName.x = 50;
            _SafeStr_7885.x = 50;
            _SafeStr_7885.width = 260;
            LoaderUI.lineUpVertically(_loc3_,30,_roomName);
            LoaderUI.lineUpVertically(_loc3_,55,_SafeStr_7885);
            _SafeStr_7769.addChild(_SafeStr_7885);
            _SafeStr_7769.addChild(_roomName);
         }
         _SafeStr_8333 = 1;
         if(!_SafeStr_3635)
         {
            _SafeStr_3635 = Bitmap(new room_selected_icon_png());
            _SafeStr_7769.addChild(_SafeStr_3635);
         }
         _SafeStr_7769.visible = _SafeStr_8106 == _numOfRooms;
         _SafeStr_8930.visible = _SafeStr_8106 == _numOfRooms;
         chooseRoom();
      }
      
      private function getRoomDescription() : void
      {
         var _loc1_:String = _SafeStr_8201[_SafeStr_8333 - 1];
         _roomName.text = _newUserFlow.getLocalization("room.name." + _loc1_,"Room " + _loc1_);
         _SafeStr_7885.text = _newUserFlow.getLocalization("room.description." + _loc1_,"\nTwo-line description");
      }
      
      private function onButtonSelect(param1:DisplayObject) : void
      {
         var _loc2_:String = _SafeStr_8201[_SafeStr_8333 - 1];
         _newUserFlow.communicationManager.connection.send(new _SafeCls_1068(_loc2_));
      }
      
      private function onRoomClick(param1:Event) : void
      {
         _SafeStr_8333 = int(param1.currentTarget.name);
         chooseRoom();
      }
      
      private function roomImageLoadCompleteHandler(param1:Event) : void
      {
         _SafeStr_8106 = _SafeStr_8106 + 1;
         if(_SafeStr_8106 == _numOfRooms)
         {
            initView();
         }
      }
      
      private function chooseRoom() : void
      {
         var _loc1_:Sprite = _roomImageContainers[_SafeStr_8333 - 1];
         if(_loc1_ == null)
         {
            return;
         }
         _SafeStr_3635.x = _loc1_.x;
         _SafeStr_3635.y = _loc1_.y + _loc1_.height - _SafeStr_3635.height;
         _SafeStr_3635.visible = true;
         _SafeStr_8930.visible = _SafeStr_8106 == _numOfRooms;
         getRoomDescription();
      }
      
      public function dispose() : void
      {
         if(disposed)
         {
            return;
         }
         _newUserFlow.communicationManager.removeHabboConnectionMessageEvent(_SafeStr_9749);
         if(_container)
         {
            while(_container.numChildren > 0)
            {
               _container.removeChildAt(0);
            }
         }
         _container = null;
         _SafeStr_8664 = null;
         _newUserFlow = null;
      }
      
      public function get disposed() : Boolean
      {
         return _newUserFlow == null;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_47 = "_-cU"
 * @identifier _SafeCls_862 = "_-i1t"
 * @identifier _SafeCls_1068 = "_-k1d"
 * @identifier _SafeCls_1195 = "_-EN"
 * @identifier _SafeCls_1783 = "_-T1l"
 * @identifier _SafePkg_156 = "_-y1G"
 * @identifier _SafePkg_275 = "_-yx"
 * @identifier _SafePkg_416 = "_-j1n"
 * @identifier _SafePkg_1492 = "_-820"
 * @identifier _SafeStr_3635 = "_-u1u"
 * @identifier _SafeStr_3818 = "_-A"
 * @identifier _SafeStr_7769 = "_-zx"
 * @identifier _SafeStr_7885 = "_-H4"
 * @identifier _SafeStr_8106 = "_-v1F"
 * @identifier _SafeStr_8201 = "_-H21"
 * @identifier _SafeStr_8333 = "_-d4"
 * @identifier _SafeStr_8664 = "_-C1a"
 * @identifier _SafeStr_8930 = "_-32q"
 * @identifier _SafeStr_9749 = "_-L2z"
 */
