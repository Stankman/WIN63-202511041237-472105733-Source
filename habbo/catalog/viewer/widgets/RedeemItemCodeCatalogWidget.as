package com.sulake.habbo.catalog.viewer.widgets
{
   import com.sulake.core.window._SafeCls_5959;
   import com.sulake.core.window._SafeCls_5986;
   import com.sulake.core.window.components.ITextFieldWindow;
   import com.sulake.core.window.components._SafeCls_5973;
   import com.sulake.core.window.events.WindowKeyboardEvent;
   import com.sulake.core.window.events.WindowMouseEvent;
   import com.sulake.core.window.events._SafeCls_5966;
   import com.sulake.core.window.utils._SafeCls_5964;
   
   public class RedeemItemCodeCatalogWidget extends CatalogWidget implements _SafeCls_6184
   {
      
      private var _SafeStr_7894:_SafeCls_5973;
      
      private var _SafeStr_7963:ITextFieldWindow;
      
      public function RedeemItemCodeCatalogWidget(param1:_SafeCls_5986)
      {
         super(param1);
      }
      
      override public function dispose() : void
      {
         super.dispose();
         if(_SafeStr_7894 != null)
         {
            _SafeStr_7894.removeEventListener("WME_CLICK",onRedeem);
            _SafeStr_7894 = null;
         }
         if(_SafeStr_7963 != null)
         {
            _SafeStr_7963.removeEventListener("WKE_KEY_DOWN",windowKeyEventProcessor);
            _SafeStr_7963 = null;
         }
      }
      
      override public function init() : Boolean
      {
         if(!super.init())
         {
            return false;
         }
         _SafeStr_7894 = _window.findChildByName("redeem") as _SafeCls_5973;
         if(_SafeStr_7894 != null)
         {
            _SafeStr_7894.addEventListener("WME_CLICK",onRedeem);
         }
         _SafeStr_7963 = _window.findChildByName("voucher_code") as ITextFieldWindow;
         if(_SafeStr_7963 != null)
         {
            _SafeStr_7963.addEventListener("WKE_KEY_DOWN",windowKeyEventProcessor);
         }
         return true;
      }
      
      private function onRedeem(param1:WindowMouseEvent) : void
      {
         redeem();
      }
      
      private function windowKeyEventProcessor(param1:_SafeCls_5966 = null, param2:_SafeCls_5959 = null) : void
      {
         var _loc3_:WindowKeyboardEvent = param1 as WindowKeyboardEvent;
         if(_loc3_.charCode == 13)
         {
            redeem();
         }
      }
      
      private function redeem() : void
      {
         var voucher:String;
         var input:_SafeCls_5959 = _window.findChildByName("voucher_code");
         if(input != null)
         {
            voucher = input.caption;
            if(voucher.length > 0)
            {
               page.viewer.catalog.redeemVoucher(voucher);
               input.caption = "";
            }
            else
            {
               page.viewer.catalog.windowManager.alert("${catalog.voucher.empty.title}","${catalog.voucher.empty.desc}",0,function(param1:_SafeCls_5964, param2:_SafeCls_5966):void
               {
                  param1.dispose();
               });
            }
         }
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_5959 = "_-02Z"
 * @identifier _SafeCls_5964 = "_-H1p"
 * @identifier _SafeCls_5966 = "_-YT"
 * @identifier _SafeCls_5973 = "_-e1d"
 * @identifier _SafeCls_5986 = "_-Ru"
 * @identifier _SafeCls_6184 = "_-HU"
 * @identifier _SafeStr_7894 = "_-m15"
 * @identifier _SafeStr_7963 = "_-f1d"
 */
