package com.sulake.habbo.help
{
   import com.sulake.core.assets.XmlAsset;
   import com.sulake.core.runtime._SafeCls_75;
   import com.sulake.core.window._SafeCls_5959;
   import com.sulake.core.window._SafeCls_5986;
   import com.sulake.core.window.components.ITextWindow;
   import com.sulake.core.window.components._SafeCls_6138;
   import com.sulake.core.window.events.WindowMouseEvent;
   import com.sulake.habbo.toolbar.events.HabboToolbarEvent;
   import flash.geom.Point;
   import flash.geom.Rectangle;
   
   public class WelcomeScreenController implements _SafeCls_75
   {
      
      private var _habboHelp:HabboHelp;
      
      private var _disposed:Boolean;
      
      private var _window:_SafeCls_5986;
      
      private var _SafeStr_6749:Point = new Point(72,10);
      
      private var _SafeStr_9255:String;
      
      private var _SafeStr_9066:int;
      
      private var _SafeStr_9282:String;
      
      public function WelcomeScreenController(param1:HabboHelp)
      {
         super();
         _habboHelp = param1;
      }
      
      public function get disposed() : Boolean
      {
         return _disposed;
      }
      
      public function dispose() : void
      {
         if(_habboHelp)
         {
            _habboHelp.removeUpdateReceiver(this);
            _habboHelp = null;
         }
         if(_window)
         {
            _window.findChildByName("close").removeEventListener("WME_CLICK",onCloseButton);
            _window.findChildByName("click").removeEventListener("WME_CLICK",onRegionClick);
            _window.dispose();
            _window = null;
         }
         _disposed = true;
      }
      
      public function showWelcomeScreen(param1:String, param2:String, param3:int, param4:String) : void
      {
         if(_disposed)
         {
            return;
         }
         _SafeStr_9255 = param1;
         _SafeStr_9066 = param3;
         _SafeStr_9282 = param4;
         if(_window == null)
         {
            initializeWindow();
         }
         var _loc5_:ITextWindow = ITextWindow(_window.findChildByName("text"));
         _loc5_.caption = "${" + param2 + "}";
         _loc5_.height = _loc5_.textHeight + 5;
         updatePosition();
         this.registerUpdates();
         _window.visible = true;
         _window.activate();
      }
      
      private function initializeWindow() : void
      {
         var _loc1_:XmlAsset = _habboHelp.assets.getAssetByName("welcome_screen_xml") as XmlAsset;
         _window = _habboHelp.windowManager.buildFromXML(_loc1_.content as XML,2) as _SafeCls_5986;
         var _loc3_:_SafeCls_6138 = _window.findChildByName("frame") as _SafeCls_6138;
         _loc3_.header.visible = false;
         _loc3_.content.y -= 20;
         var _loc2_:ITextWindow = _window.findChildByName("text") as ITextWindow;
         _loc2_.height = _loc2_.textHeight + 5;
         _loc3_.content.setParamFlag(2048,false);
         _loc3_.height -= 20;
         _window.findChildByName("close").addEventListener("WME_CLICK",onCloseButton);
         _window.findChildByName("click").addEventListener("WME_CLICK",onRegionClick);
      }
      
      private function updatePosition() : void
      {
         var _loc1_:Rectangle = _habboHelp.toolbar.getIconLocation(_SafeStr_9255);
         var _loc2_:_SafeCls_5959 = _window.findChildByName("arrow");
         var _loc3_:_SafeCls_5959 = _window.findChildByName("arrow_right");
         if(_loc1_ == null)
         {
            _loc1_ = new Rectangle(0,0,_window.width,_window.height);
         }
         if(_SafeStr_9066 == 0)
         {
            _SafeStr_6749.x = 72;
            _window.x = -_window.width;
            _loc2_.y = (_window.height - _loc2_.height) / 2;
            _loc2_.visible = true;
            _loc3_.visible = false;
         }
         else
         {
            _SafeStr_6749.x = _loc1_.x - _window.width;
            _window.x = _loc1_.x + _loc1_.width + _window.width;
            _loc3_.y = (_window.height - _loc2_.height) / 2;
            _loc3_.visible = true;
            _loc2_.visible = false;
         }
         if(_loc1_ != null)
         {
            _SafeStr_6749.y = _loc1_.y + _loc1_.height / 2 - _window.height / 2;
         }
         else
         {
            _SafeStr_6749.y = 0;
         }
         _window.y = _SafeStr_6749.y;
      }
      
      private function onCloseButton(param1:WindowMouseEvent) : void
      {
         closeWindow();
      }
      
      private function onRegionClick(param1:WindowMouseEvent) : void
      {
         if(_SafeStr_9282 != null)
         {
            _habboHelp.toolbar.toggleWindowVisibility(_SafeStr_9282);
         }
         closeWindow();
      }
      
      private function closeWindow() : void
      {
         if(!_window)
         {
            return;
         }
         _window.visible = false;
         dispose();
      }
      
      public function update(param1:uint) : void
      {
         var _loc3_:Point = null;
         if(_window == null)
         {
            _habboHelp.removeUpdateReceiver(this);
            return;
         }
         var _loc2_:Number = Point.distance(_window.position,_SafeStr_6749);
         if(_loc2_ > 5)
         {
            _loc3_ = Point.interpolate(_window.position,_SafeStr_6749,0.5);
            _window.x = _loc3_.x;
            _window.y = _loc3_.y;
         }
         else
         {
            _window.x = _SafeStr_6749.x;
            _window.y = _SafeStr_6749.y;
            _habboHelp.removeUpdateReceiver(this);
         }
      }
      
      private function registerUpdates() : void
      {
         _habboHelp.removeUpdateReceiver(this);
         _habboHelp.registerUpdateReceiver(this,10);
      }
      
      public function onHabboToolbarEvent(param1:HabboToolbarEvent) : void
      {
         var _loc2_:Rectangle = null;
         if(_disposed)
         {
            return;
         }
         switch(param1.type)
         {
            case "HTE_RESIZED":
               if(_habboHelp != null)
               {
                  _loc2_ = _habboHelp.toolbar.getIconLocation(_SafeStr_9255);
               }
               if(_loc2_ != null)
               {
                  _SafeStr_6749.y = _loc2_.y + _loc2_.height / 2 - _window.height / 2;
                  _window.y = _SafeStr_6749.y;
               }
               break;
            case "HTE_TOOLBAR_CLICK":
            case "HTE_GROUP_ROOM_INFO_CLICK":
               closeWindow();
         }
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_75 = "_-5a"
 * @identifier _SafeCls_5959 = "_-02Z"
 * @identifier _SafeCls_5986 = "_-Ru"
 * @identifier _SafeCls_6138 = "_-pT"
 * @identifier _SafeStr_6749 = "_-DO"
 * @identifier _SafeStr_9066 = "_-jj"
 * @identifier _SafeStr_9255 = "_-aB"
 * @identifier _SafeStr_9282 = "_-M1W"
 */
