package com.sulake.habbo.ui.widget.avatarinfo
{
   import com.sulake.core.assets.XmlAsset;
   import com.sulake.core.window._SafeCls_5959;
   import com.sulake.core.window._SafeCls_5986;
   import com.sulake.core.window.components.IItemListWindow;
   import com.sulake.core.window.events._SafeCls_5966;
   
   public class DecorateModeView extends AvatarContextInfoButtonView
   {
      
      public function DecorateModeView(param1:AvatarInfoWidget, param2:int, param3:String, param4:int)
      {
         super(param1);
         _SafeStr_6705 = false;
         AvatarContextInfoButtonView.setup(this,param2,param3,param4,1);
      }
      
      override protected function updateWindow() : void
      {
         var _loc1_:XML = null;
         if(!_SafeStr_6541 || !_SafeStr_6541.assets || !_SafeStr_6541.windowManager)
         {
            return;
         }
         if(!_window)
         {
            _loc1_ = XmlAsset(_SafeStr_6541.assets.getAssetByName("own_avatar_decorating")).content as XML;
            _window = _SafeStr_6541.windowManager.buildFromXML(_loc1_,0) as _SafeCls_5986;
            if(!_window)
            {
               return;
            }
            _window.addEventListener("WME_OVER",onMouseHoverEvent);
            _window.addEventListener("WME_OUT",onMouseHoverEvent);
            _SafeStr_6556 = _window.findChildByName("buttons") as IItemListWindow;
            _SafeStr_6556.procedure = eventProc;
            updateButtons();
         }
         activeView = _window;
      }
      
      override public function show() : void
      {
         if(_SafeStr_6622 != null)
         {
            _SafeStr_6622.visible = true;
            _SafeStr_6622.activate();
         }
      }
      
      override public function hide(param1:Boolean) : void
      {
         if(_SafeStr_6622 != null)
         {
            _SafeStr_6622.visible = false;
         }
         _SafeStr_6679 = false;
      }
      
      override protected function set activeView(param1:_SafeCls_5986) : void
      {
         if(!param1)
         {
            return;
         }
         _SafeStr_6622 = param1;
      }
      
      public function isVisible() : Boolean
      {
         return _SafeStr_6622 && _SafeStr_6622.visible;
      }
      
      public function updateButtons() : void
      {
         showButton("decorate");
      }
      
      private function eventProc(param1:_SafeCls_5966, param2:_SafeCls_5959) : void
      {
         if(disposed)
         {
            return;
         }
         if(!_window || Boolean(_window.disposed))
         {
            return;
         }
         if(param1.type == "WME_CLICK")
         {
            if(param2.name == "button")
            {
               var _loc3_:* = param2.parent.name;
               if("decorate" === _loc3_)
               {
                  widget.isUserDecorating = false;
               }
            }
         }
         else if(param1.type == "WME_OVER")
         {
            super.buttonEventProc(param1,param2);
            _SafeStr_6679 = true;
         }
         else if(param1.type == "WME_OUT")
         {
            super.buttonEventProc(param1,param2);
            _SafeStr_6679 = false;
         }
         else
         {
            super.buttonEventProc(param1,param2);
         }
      }
      
      override public function get maximumBlend() : Number
      {
         return 0.8;
      }
      
      private function get widget() : AvatarInfoWidget
      {
         return _SafeStr_6541 as AvatarInfoWidget;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_5959 = "_-02Z"
 * @identifier _SafeCls_5966 = "_-YT"
 * @identifier _SafeCls_5986 = "_-Ru"
 * @identifier _SafeStr_6541 = "_-c1n"
 * @identifier _SafeStr_6556 = "_-O23"
 * @identifier _SafeStr_6622 = "_-N1p"
 * @identifier _SafeStr_6679 = "_-f16"
 * @identifier _SafeStr_6705 = "_-u15"
 */
