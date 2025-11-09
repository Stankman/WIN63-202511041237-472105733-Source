package com.sulake.habbo.ui.widget.friendrequest
{
   import com.sulake.core.assets.BitmapDataAsset;
   import com.sulake.core.assets.XmlAsset;
   import com.sulake.core.window._SafeCls_5959;
   import com.sulake.core.window._SafeCls_5986;
   import com.sulake.core.window.components.IIconWindow;
   import com.sulake.core.window.components.IRegionWindow;
   import com.sulake.core.window.components.ITextWindow;
   import com.sulake.core.window.components._SafeCls_6139;
   import com.sulake.core.window.events.WindowMouseEvent;
   import com.sulake.core.window.events._SafeCls_5966;
   import flash.display.BitmapData;
   import flash.geom.Point;
   import flash.geom.Rectangle;
   
   public class FriendRequestDialog
   {
      
      private var _window:_SafeCls_5986;
      
      private var _SafeStr_6541:FriendRequestWidget;
      
      private var _SafeStr_2805:int;
      
      private var _SafeStr_2533:int;
      
      private var _userName:String;
      
      private var _SafeStr_6679:Boolean = false;
      
      private var _SafeStr_8924:Boolean = false;
      
      private var _SafeStr_8976:Boolean = false;
      
      public function FriendRequestDialog(param1:FriendRequestWidget, param2:int, param3:int, param4:String)
      {
         super();
         _SafeStr_6541 = param1;
         _SafeStr_2805 = param2;
         _SafeStr_2533 = param3;
         _userName = param4;
      }
      
      public function dispose() : void
      {
         _SafeStr_6541 = null;
         if(_window)
         {
            _window.dispose();
         }
         _window = null;
      }
      
      private function addMouseClickListener(param1:_SafeCls_5959, param2:Function) : void
      {
         if(param1 != null)
         {
            param1.setParamFlag(1,true);
            param1.addEventListener("WME_CLICK",param2);
         }
      }
      
      private function createWindow() : void
      {
         if(!_SafeStr_6541 || !_SafeStr_6541.assets || !_SafeStr_6541.windowManager)
         {
            return;
         }
         var _loc3_:XmlAsset = _SafeStr_6541.assets.getAssetByName("instant_friend_request") as XmlAsset;
         if(!_loc3_)
         {
            return;
         }
         _window = _SafeStr_6541.windowManager.buildFromXML(_loc3_.content as XML,0) as _SafeCls_5986;
         if(!_window)
         {
            return;
         }
         _window.addEventListener("WE_DEACTIVATED",onDeactivated);
         var _loc6_:IRegionWindow = _window.findChildByName("profile_region") as IRegionWindow;
         if(_loc6_)
         {
            _loc6_.procedure = onProfile;
            _loc6_.toolTipCaption = _SafeStr_6541.localizations.getLocalization("infostand.profile.link.tooltip","");
            _loc6_.toolTipDelay = 100;
         }
         var _loc4_:ITextWindow = _window.findChildByName("text") as ITextWindow;
         if(_loc4_)
         {
            _loc4_.text = _SafeStr_6541.localizations.registerParameter("widget.friendrequest.from","username",_userName);
         }
         var _loc7_:_SafeCls_5959 = _window.findChildByName("accept_button");
         addMouseClickListener(_loc7_,onAccept);
         var _loc5_:_SafeCls_5959 = _window.findChildByName("decline_button");
         addMouseClickListener(_loc5_,onDecline);
         var _loc2_:_SafeCls_5959 = _window.findChildByName("close_button");
         addMouseClickListener(_loc2_,onClose);
         var _loc1_:IIconWindow = _window.findChildByName("profile_icon") as IIconWindow;
         _loc1_.procedure = onProfileIcon;
         _window.procedure = windowEventHandler;
         _window.visible = false;
      }
      
      private function windowEventHandler(param1:_SafeCls_5966, param2:_SafeCls_5959) : void
      {
         if(!param1)
         {
            return;
         }
         switch(param1.type)
         {
            case "WME_OVER":
               _SafeStr_6679 = true;
               break;
            case "WME_OUT":
               _SafeStr_6679 = false;
               break;
            case "WME_DOWN":
               _SafeStr_8924 = true;
               break;
            case "WME_UP":
            case "WME_UP_OUTSIDE":
               _SafeStr_8924 = false;
         }
      }
      
      public function setImageAsset(param1:_SafeCls_6139, param2:String) : void
      {
         if(!param1 || !_SafeStr_6541 || !_SafeStr_6541.assets)
         {
            return;
         }
         var _loc4_:BitmapDataAsset = _SafeStr_6541.assets.getAssetByName(param2) as BitmapDataAsset;
         if(!_loc4_)
         {
            return;
         }
         var _loc3_:BitmapData = _loc4_.content as BitmapData;
         if(!_loc3_)
         {
            return;
         }
         if(param1.bitmap)
         {
            param1.bitmap.dispose();
         }
         param1.bitmap = new BitmapData(param1.width,param1.height,true,0);
         param1.bitmap.draw(_loc3_);
      }
      
      public function get userId() : int
      {
         return _SafeStr_2533;
      }
      
      public function show() : void
      {
         if(_window != null)
         {
            _window.visible = true;
            _window.activate();
         }
      }
      
      public function set targetRect(param1:Rectangle) : void
      {
         var _loc4_:Point = null;
         if(!param1)
         {
            _SafeStr_6541.ignoreRequest(_SafeStr_2805);
            return;
         }
         if(_SafeStr_6679 || _SafeStr_8924)
         {
            return;
         }
         var _loc2_:Boolean = true;
         if(!_window)
         {
            createWindow();
            _loc2_ = false;
         }
         if(!_window)
         {
            return;
         }
         var _loc5_:Point = new Point(param1.left + param1.width / 2 - _window.width / 2,param1.top - _window.height + 10);
         var _loc3_:Number = Point.distance(_window.position,_loc5_);
         if(_loc2_ && _loc3_ > 5)
         {
            _loc4_ = Point.interpolate(_window.position,_loc5_,0.5);
            _window.x = _loc4_.x;
            _window.y = _loc4_.y;
         }
         else
         {
            _window.x = _loc5_.x;
            _window.y = _loc5_.y;
         }
         if(!_window.visible)
         {
            show();
         }
         if(_SafeStr_8976)
         {
            show();
            _SafeStr_8976 = false;
         }
      }
      
      private function onDeactivated(param1:_SafeCls_5966) : void
      {
         _SafeStr_8976 = true;
      }
      
      private function onClose(param1:WindowMouseEvent) : void
      {
         if(_SafeStr_6541 != null)
         {
            _SafeStr_6541.ignoreRequest(_SafeStr_2805);
         }
      }
      
      private function onAccept(param1:WindowMouseEvent) : void
      {
         if(_SafeStr_6541 != null)
         {
            _SafeStr_6541.acceptRequest(_SafeStr_2805);
         }
      }
      
      private function onDecline(param1:WindowMouseEvent) : void
      {
         if(_SafeStr_6541 != null)
         {
            _SafeStr_6541.declineRequest(_SafeStr_2805);
         }
      }
      
      private function onProfile(param1:_SafeCls_5966, param2:_SafeCls_5959) : void
      {
         var _loc3_:ITextWindow = null;
         if(param1.type == "WME_CLICK")
         {
            _SafeStr_6541.showProfile(_SafeStr_2533,"instantFriendRequest_name");
         }
         if(param1.type == "WME_OVER")
         {
            _loc3_ = _window.findChildByName("text") as ITextWindow;
            _loc3_.underline = true;
         }
         if(param1.type == "WME_OUT")
         {
            _loc3_ = _window.findChildByName("text") as ITextWindow;
            _loc3_.underline = false;
         }
      }
      
      private function onProfileIcon(param1:_SafeCls_5966, param2:_SafeCls_5959) : void
      {
         var _loc3_:IIconWindow = null;
         if(param1.type == "WME_CLICK")
         {
            _SafeStr_6541.showProfile(_SafeStr_2533,"instantFriendRequest_icon");
         }
         if(param1.type == "WME_OVER")
         {
            _loc3_ = _window.findChildByName("profile_icon") as IIconWindow;
            _loc3_.style = 22;
            _loc3_.invalidate();
         }
         if(param1.type == "WME_OUT")
         {
            _loc3_ = _window.findChildByName("profile_icon") as IIconWindow;
            _loc3_.style = 21;
            _loc3_.invalidate();
         }
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_5959 = "_-02Z"
 * @identifier _SafeCls_5966 = "_-YT"
 * @identifier _SafeCls_5986 = "_-Ru"
 * @identifier _SafeCls_6139 = "_-b1g"
 * @identifier _SafeStr_2533 = "_-g1E"
 * @identifier _SafeStr_2805 = "_-Q1v"
 * @identifier _SafeStr_6541 = "_-c1n"
 * @identifier _SafeStr_6679 = "_-f16"
 * @identifier _SafeStr_8924 = "_-I2M"
 * @identifier _SafeStr_8976 = "_-w1B"
 */
