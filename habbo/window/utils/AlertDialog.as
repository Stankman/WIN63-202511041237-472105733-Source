package com.sulake.habbo.window.utils
{
   import com.sulake.core.window._SafeCls_5959;
   import com.sulake.core.window.components.IInteractiveWindow;
   import com.sulake.core.window.components.IItemListWindow;
   import com.sulake.core.window.components.ITextWindow;
   import com.sulake.core.window.components._SafeCls_6138;
   import com.sulake.core.window.events._SafeCls_5966;
   import com.sulake.core.window.utils.INotify;
   import com.sulake.core.window.utils._SafeCls_6190;
   import com.sulake.core.window.utils._SafeCls_5964;
   import com.sulake.habbo.window._SafeCls_4295;
   
   public class AlertDialog implements _SafeCls_5964, INotify
   {
      
      protected static const LIST_BUTTONS:String = "_alert_button_list";
      
      protected static const _SafeStr_10739:String = "_alert_button_ok";
      
      protected static const _SafeStr_10415:String = "_alert_button_cancel";
      
      protected static const BUTTON_CUSTOM:String = "_alert_button_custom";
      
      protected static const _SafeStr_10523:String = "header_button_close";
      
      protected static const _SafeStr_10364:String = "_alert_text_summary";
      
      private static var _SafeStr_3574:uint = 0;
      
      protected var _SafeStr_2752:String = "";
      
      protected var _SafeStr_2726:String = "";
      
      protected var _disposed:Boolean = false;
      
      protected var _callback:Function = null;
      
      protected var _window:_SafeCls_6138;
      
      protected var _SafeStr_6834:IModalDialog;
      
      public function AlertDialog(param1:_SafeCls_4295, param2:XML, param3:String, param4:String, param5:uint, param6:Function, param7:Boolean)
      {
         super();
         _SafeStr_3574 = _SafeStr_3574 + 1;
         if(param7)
         {
            _SafeStr_6834 = param1.buildModalDialogFromXML(param2);
            _window = _SafeStr_6834.rootWindow as _SafeCls_6138;
         }
         else
         {
            _window = param1.buildFromXML(param2,2) as _SafeCls_6138;
         }
         if(param5 == 0)
         {
            param5 = uint(0x10 | 1 | 2);
         }
         var _loc9_:IItemListWindow = _window.findChildByName("_alert_button_list") as IItemListWindow;
         if(_loc9_)
         {
            if(!(param5 & 0x10))
            {
               var _loc8_:_SafeCls_5959 = _loc9_.getListItemByName("_alert_button_ok");
               _loc8_.dispose();
            }
            if(!(param5 & 0x20))
            {
               _loc8_ = _loc9_.getListItemByName("_alert_button_cancel");
               _loc8_.dispose();
            }
            if(!(param5 & 0x40))
            {
               _loc8_ = _loc9_.getListItemByName("_alert_button_custom");
               _loc8_.dispose();
            }
         }
         _window.procedure = dialogEventProc;
         _window.center();
         this.title = param3;
         this.summary = param4;
         this.callback = param6;
      }
      
      public function dispose() : void
      {
         if(!_disposed)
         {
            if(_SafeStr_6834 && !_SafeStr_6834.disposed)
            {
               _SafeStr_6834.dispose();
               _SafeStr_6834 = null;
               _window = null;
            }
            if(_window && !_window.disposed)
            {
               _window.dispose();
               _window = null;
            }
            _callback = null;
            _disposed = true;
         }
      }
      
      protected function dialogEventProc(param1:_SafeCls_5966, param2:_SafeCls_5959) : void
      {
         var _loc3_:_SafeCls_5966 = null;
         if(param1.type == "WME_CLICK")
         {
            switch(param2.name)
            {
               case "_alert_button_ok":
                  if(_callback != null)
                  {
                     _loc3_ = _SafeCls_5966.allocate("WE_OK",null,null);
                     _callback(this,_loc3_);
                     _loc3_.recycle();
                     break;
                  }
                  dispose();
                  break;
               case "header_button_close":
               case "_alert_button_cancel":
                  if(_callback != null)
                  {
                     _loc3_ = _SafeCls_5966.allocate("WE_CANCEL",null,null);
                     _callback(this,_loc3_);
                     _loc3_.recycle();
                     break;
                  }
                  dispose();
            }
         }
      }
      
      public function getButtonCaption(param1:int) : _SafeCls_6190
      {
         var _loc2_:IInteractiveWindow = null;
         if(!_disposed)
         {
            switch(param1)
            {
               case 16:
                  _loc2_ = _window.findChildByName("_alert_button_ok") as IInteractiveWindow;
                  break;
               case 32:
                  _loc2_ = _window.findChildByName("_alert_button_cancel") as IInteractiveWindow;
                  break;
               case 64:
                  _loc2_ = _window.findChildByName("_alert_button_custom") as IInteractiveWindow;
            }
         }
         return _loc2_ ? new AlertDialogCaption(_loc2_.caption,_loc2_.toolTipCaption,_loc2_.visible) : null;
      }
      
      public function setButtonCaption(param1:int, param2:_SafeCls_6190) : void
      {
         var _loc3_:IInteractiveWindow = null;
         if(!_disposed)
         {
            switch(param1)
            {
               case 16:
                  _loc3_ = _window.findChildByName("_alert_button_ok") as IInteractiveWindow;
                  break;
               case 32:
                  _loc3_ = _window.findChildByName("_alert_button_cancel") as IInteractiveWindow;
                  break;
               case 64:
                  _loc3_ = _window.findChildByName("_alert_button_custom") as IInteractiveWindow;
            }
         }
         if(_loc3_)
         {
            _loc3_.caption = param2.text;
         }
      }
      
      public function set title(param1:String) : void
      {
         _SafeStr_2752 = param1;
         if(_window)
         {
            _window.caption = _SafeStr_2752;
         }
      }
      
      public function get title() : String
      {
         return _SafeStr_2752;
      }
      
      public function set summary(param1:String) : void
      {
         _SafeStr_2726 = param1;
         if(_window)
         {
            ITextWindow(_window.findChildByTag("DESCRIPTION")).text = _SafeStr_2726;
         }
      }
      
      public function get summary() : String
      {
         return _SafeStr_2726;
      }
      
      public function set titleBarColor(param1:uint) : void
      {
         if(!_window)
         {
            return;
         }
         _window.color = param1;
      }
      
      public function get titleBarColor() : uint
      {
         if(!_window)
         {
            return 0;
         }
         return _window.color;
      }
      
      public function set callback(param1:Function) : void
      {
         _callback = param1;
      }
      
      public function get callback() : Function
      {
         return _callback;
      }
      
      public function get disposed() : Boolean
      {
         return _disposed;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_4295 = "_-Ri"
 * @identifier _SafeCls_5959 = "_-02Z"
 * @identifier _SafeCls_5964 = "_-H1p"
 * @identifier _SafeCls_5966 = "_-YT"
 * @identifier _SafeCls_6138 = "_-pT"
 * @identifier _SafeCls_6190 = "_-027"
 * @identifier _SafeStr_2726 = "_-vh"
 * @identifier _SafeStr_2752 = "_-H1b"
 * @identifier _SafeStr_3574 = "_-8r"
 * @identifier _SafeStr_6834 = "_-81D"
 * @identifier _SafeStr_10364 = "_-72E"
 * @identifier _SafeStr_10415 = "_-xE"
 * @identifier _SafeStr_10523 = "_-51X"
 * @identifier _SafeStr_10739 = "_-Uw"
 */
