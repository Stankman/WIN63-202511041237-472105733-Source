package com.sulake.habbo.navigator
{
   import com.sulake.core.window._SafeCls_5959;
   import com.sulake.core.window._SafeCls_5986;
   import com.sulake.core.window.components.ITextFieldWindow;
   import com.sulake.core.window.components.ITextWindow;
   import com.sulake.core.window.events.WindowKeyboardEvent;
   import com.sulake.core.window.events._SafeCls_5966;
   import flash.geom.Point;
   
   public class TextFieldManager
   {
      
      private var _navigator:_SafeCls_4297;
      
      private var _SafeStr_6647:ITextFieldWindow;
      
      private var _includeInfo:Boolean;
      
      private var _SafeStr_9021:String = "";
      
      private var _maxTextLen:int;
      
      private var _SafeStr_9209:Function;
      
      private var _SafeStr_10138:String = "";
      
      private var _errorPopup:_SafeCls_5986;
      
      private var _SafeStr_10135:Boolean;
      
      private var _orgTextBackgroundColor:uint;
      
      public function TextFieldManager(param1:_SafeCls_4297, param2:ITextFieldWindow, param3:int = 1000, param4:Function = null, param5:String = null)
      {
         super();
         _navigator = param1;
         _SafeStr_6647 = param2;
         _maxTextLen = param3;
         param2.maxChars = param3;
         _SafeStr_9209 = param4;
         if(param5 != null)
         {
            _includeInfo = true;
            _SafeStr_9021 = param5;
            _SafeStr_6647.text = param5;
         }
         Util.setProcDirectly(_SafeStr_6647,onInputClick);
         _SafeStr_6647.addEventListener("WKE_KEY_DOWN",checkEnterPress);
         _SafeStr_6647.addEventListener("WE_CHANGE",checkMaxLen);
         this._SafeStr_10135 = _SafeStr_6647.textBackground;
         this._orgTextBackgroundColor = _SafeStr_6647.textBackgroundColor;
      }
      
      public function dispose() : void
      {
         if(_SafeStr_6647)
         {
            _SafeStr_6647.dispose();
            _SafeStr_6647 = null;
         }
         if(_errorPopup)
         {
            _errorPopup.dispose();
            _errorPopup = null;
         }
         _navigator = null;
      }
      
      public function checkMandatory(param1:String) : Boolean
      {
         if(!isInputValid())
         {
            displayError(param1);
            return false;
         }
         restoreBackground();
         return true;
      }
      
      public function restoreBackground() : void
      {
         _SafeStr_6647.textBackground = this._SafeStr_10135;
         _SafeStr_6647.textBackgroundColor = this._orgTextBackgroundColor;
      }
      
      public function displayError(param1:String) : void
      {
         _SafeStr_6647.textBackground = true;
         _SafeStr_6647.textBackgroundColor = 4294021019;
         if(this._errorPopup == null)
         {
            this._errorPopup = _SafeCls_5986(_navigator.getXmlWindow("nav_error_popup"));
            _navigator.refreshButton(this._errorPopup,"popup_arrow_down",true,null,0);
            _SafeCls_5986(_SafeStr_6647.parent).addChild(this._errorPopup);
         }
         var _loc4_:ITextWindow = ITextWindow(this._errorPopup.findChildByName("error_text"));
         _loc4_.text = param1;
         _loc4_.width = _loc4_.textWidth + 5;
         _errorPopup.findChildByName("border").width = _loc4_.width + 15;
         _errorPopup.width = _loc4_.width + 15;
         var _loc2_:Point = new Point();
         _SafeStr_6647.getLocalPosition(_loc2_);
         this._errorPopup.x = _loc2_.x;
         this._errorPopup.y = _loc2_.y - this._errorPopup.height + 3;
         var _loc3_:_SafeCls_5959 = _errorPopup.findChildByName("popup_arrow_down");
         _loc3_.x = this._errorPopup.width / 2 - _loc3_.width / 2;
         _errorPopup.x += (_SafeStr_6647.width - _errorPopup.width) / 2;
         this._errorPopup.visible = true;
      }
      
      public function goBackToInitialState() : void
      {
         clearErrors();
         if(_SafeStr_9021 != null)
         {
            _SafeStr_6647.text = _SafeStr_9021;
            _includeInfo = true;
         }
         else
         {
            _SafeStr_6647.text = "";
            _includeInfo = false;
         }
      }
      
      public function getText() : String
      {
         if(_includeInfo)
         {
            return _SafeStr_10138;
         }
         return _SafeStr_6647.text;
      }
      
      public function setText(param1:String) : void
      {
         _includeInfo = false;
         _SafeStr_6647.text = param1;
      }
      
      public function clearErrors() : void
      {
         this.restoreBackground();
         if(this._errorPopup != null)
         {
            _errorPopup.visible = false;
         }
      }
      
      public function get input() : ITextFieldWindow
      {
         return _SafeStr_6647;
      }
      
      private function isInputValid() : Boolean
      {
         return !_includeInfo && Util.trim(getText()).length > 2;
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
         _SafeStr_6647.text = _SafeStr_10138;
         _includeInfo = false;
         this.restoreBackground();
      }
      
      private function checkEnterPress(param1:WindowKeyboardEvent) : void
      {
         if(param1.charCode == 13)
         {
            if(_SafeStr_9209 != null)
            {
               _SafeStr_9209();
            }
         }
      }
      
      private function checkMaxLen(param1:_SafeCls_5966) : void
      {
         var _loc2_:String = _SafeStr_6647.text;
         if(_loc2_.length > _maxTextLen)
         {
            _SafeStr_6647.text = _loc2_.substring(0,_maxTextLen);
         }
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_4297 = "_-AX"
 * @identifier _SafeCls_5959 = "_-02Z"
 * @identifier _SafeCls_5966 = "_-YT"
 * @identifier _SafeCls_5986 = "_-Ru"
 * @identifier _SafeStr_6647 = "_-zz"
 * @identifier _SafeStr_9021 = "_-tl"
 * @identifier _SafeStr_9209 = "_-y1b"
 * @identifier _SafeStr_10135 = "_-J1W"
 * @identifier _SafeStr_10138 = "_-DR"
 */
