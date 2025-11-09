package com.sulake.habbo.window.utils
{
   import com.sulake.core.assets.IAsset;
   import com.sulake.core.runtime._SafeCls_47;
   import com.sulake.core.utils._SafeCls_58;
   import com.sulake.core.window._SafeCls_5959;
   import com.sulake.core.window._SafeCls_5986;
   import com.sulake.core.window.components.IItemListWindow;
   import com.sulake.core.window.components.IStaticBitmapWrapperWindow;
   import com.sulake.core.window.components.ITextLinkWindow;
   import com.sulake.core.window.events.WindowMouseEvent;
   import com.sulake.core.window.events._SafeCls_5966;
   import com.sulake.habbo.utils.HabboWebTools;
   import com.sulake.habbo.window.HabboWindowManagerComponent;
   
   public class SimpleAlertDialog implements _SafeCls_47
   {
      
      private static const WINDOW_MARGIN:int = 10;
      
      private var _disposed:Boolean;
      
      private var _SafeStr_6834:IModalDialog;
      
      private var _SafeStr_2217:String;
      
      private var _window:_SafeCls_5986;
      
      private var _SafeStr_2134:IItemListWindow;
      
      private var _SafeStr_7681:IItemListWindow;
      
      private var _SafeStr_8388:IItemListWindow;
      
      private var _SafeStr_9025:_SafeCls_5959;
      
      private var _SafeStr_7853:_SafeCls_5959;
      
      private var _SafeStr_2630:ITextLinkWindow;
      
      private var _SafeStr_7074:IStaticBitmapWrapperWindow;
      
      private var _SafeStr_8635:Function;
      
      private var _SafeStr_8417:Function;
      
      private var _windowManager:HabboWindowManagerComponent;
      
      public function SimpleAlertDialog(param1:HabboWindowManagerComponent, param2:String, param3:String, param4:String, param5:String, param6:String, param7:_SafeCls_58, param8:String, param9:Function, param10:Function)
      {
         super();
         _SafeStr_8635 = param9;
         _SafeStr_8417 = param10;
         _windowManager = param1;
         var _loc14_:IAsset = param1.assets.getAssetByName("simple_alert_xml");
         _SafeStr_6834 = param1.buildModalDialogFromXML(_loc14_.content as XML);
         _window = _SafeCls_5986(_SafeStr_6834.rootWindow);
         _SafeStr_2134 = IItemListWindow(_window.findChildByName("list"));
         _SafeStr_7681 = IItemListWindow(_window.findChildByName("list_top"));
         _SafeStr_8388 = IItemListWindow(_window.findChildByName("list_bottom"));
         _SafeStr_9025 = _window.findChildByName("message");
         _SafeStr_7853 = _window.findChildByName("subtitle");
         _SafeStr_2630 = ITextLinkWindow(_window.findChildByName("link"));
         _SafeStr_7074 = IStaticBitmapWrapperWindow(_window.findChildByName("illustration"));
         _window.findChildByName("header_button_close").dispose();
         _window.procedure = windowProcedure;
         _window.caption = param2;
         _SafeStr_9025.caption = param4;
         if(param7 != null)
         {
            for each(var _loc13_ in [param2,param3,param4,param5])
            {
               if(_loc13_ != null && _loc13_.substr(0,2) == "${" && _loc13_.indexOf("}") > 0)
               {
                  var _loc12_:String = _loc13_.substring(2,_loc13_.indexOf("}"));
                  for(var _loc11_ in param7)
                  {
                     param1.localization.registerParameter(null,_loc11_,param7.getValue(_loc11_));
                  }
               }
            }
         }
         if(param3 != null && param3 != "")
         {
            _SafeStr_7853.caption = param3;
         }
         else
         {
            _SafeStr_7853.dispose();
            _SafeStr_7853 = null;
         }
         param6 = param1.interpolate(param6);
         if(param5 != null && param5 != "" && (param6 != null && param6 != "" || param9 != null))
         {
            _SafeStr_2630.caption = param5;
            _SafeStr_2630.addEventListener("WME_CLICK",onSimpleAlertClick);
            _SafeStr_2630.immediateClickMode = true;
            _SafeStr_2217 = param6;
         }
         else
         {
            _SafeStr_2630.dispose();
            _SafeStr_2630 = null;
         }
         if(param8 != null && param8 != "")
         {
            _SafeStr_7074.addEventListener("WE_RESIZED",onIllustrationResized);
            _SafeStr_7074.assetUri = param8;
         }
         else
         {
            _SafeStr_7074.dispose();
            _SafeStr_7074 = null;
         }
         resizeWindow();
      }
      
      public function dispose() : void
      {
         if(!_disposed)
         {
            close();
            _windowManager = null;
            _disposed = true;
         }
      }
      
      public function get disposed() : Boolean
      {
         return _disposed;
      }
      
      private function close() : void
      {
         if(_SafeStr_8417 != null)
         {
            _SafeStr_8417();
         }
         if(_SafeStr_6834 != null)
         {
            if(_SafeStr_2630 != null)
            {
               _SafeStr_2630.removeEventListener("WME_CLICK",onSimpleAlertClick);
               _SafeStr_2630 = null;
            }
            if(_SafeStr_7074)
            {
               _SafeStr_7074.removeEventListener("WE_RESIZED",onIllustrationResized);
               _SafeStr_7074 = null;
            }
            _window = null;
            _SafeStr_2134 = null;
            _SafeStr_7681 = null;
            _SafeStr_8388 = null;
            _SafeStr_9025 = null;
            _SafeStr_7853 = null;
            _SafeStr_8635 = null;
            _SafeStr_8417 = null;
            _SafeStr_6834.dispose();
            _SafeStr_6834 = null;
         }
      }
      
      private function windowProcedure(param1:_SafeCls_5966, param2:_SafeCls_5959) : void
      {
         if(param1.type == "WME_CLICK" && param2.name == "close_button")
         {
            dispose();
         }
      }
      
      private function onSimpleAlertClick(param1:WindowMouseEvent) : void
      {
         if(_SafeStr_2217 != null && _SafeStr_2217.length > 0)
         {
            if(_SafeStr_2217.substr(0,6) == "event:")
            {
               _windowManager.context.createLinkEvent(_SafeStr_2217.substr(6));
               dispose();
            }
            else
            {
               HabboWebTools.openWebPage(_SafeStr_2217,"habboMain");
            }
         }
         else if(_SafeStr_8635 != null)
         {
            _SafeStr_8635();
            dispose();
         }
      }
      
      private function onIllustrationResized(param1:_SafeCls_5966) : void
      {
         _SafeStr_7681.x = _SafeStr_7074.width + 10;
         _SafeStr_8388.width = _SafeStr_7681.right;
         _window.width = _SafeStr_7681.right + 2 * 10;
         _SafeStr_7681.limits.minHeight = _SafeStr_7074.height + 10;
         resizeWindow();
      }
      
      private function resizeWindow() : void
      {
         _SafeStr_7681.arrangeListItems();
         _SafeStr_8388.arrangeListItems();
         _SafeStr_2134.arrangeListItems();
         _window.height = _SafeStr_2134.height + 40;
         _window.center();
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_47 = "_-cU"
 * @identifier _SafeCls_58 = "_-jO"
 * @identifier _SafeCls_5959 = "_-02Z"
 * @identifier _SafeCls_5966 = "_-YT"
 * @identifier _SafeCls_5986 = "_-Ru"
 * @identifier _SafeStr_2134 = "_-q1N"
 * @identifier _SafeStr_2217 = "_-ot"
 * @identifier _SafeStr_2630 = "_-8W"
 * @identifier _SafeStr_6834 = "_-81D"
 * @identifier _SafeStr_7074 = "_-R5"
 * @identifier _SafeStr_7681 = "_-o1w"
 * @identifier _SafeStr_7853 = "_-oB"
 * @identifier _SafeStr_8388 = "_-G26"
 * @identifier _SafeStr_8417 = "_-G2t"
 * @identifier _SafeStr_8635 = "_-Ca"
 * @identifier _SafeStr_9025 = "_-W1u"
 */
