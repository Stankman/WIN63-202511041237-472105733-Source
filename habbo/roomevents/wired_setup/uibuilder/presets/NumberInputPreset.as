package com.sulake.habbo.roomevents.wired_setup.uibuilder.presets
{
   import com.sulake.core.runtime.exceptions.Exception;
   import com.sulake.core.window._SafeCls_5959;
   import com.sulake.core.window.components.ITextFieldWindow;
   import com.sulake.core.window.events._SafeCls_5966;
   import com.sulake.habbo.roomevents.HabboUserDefinedRoomEvents;
   import com.sulake.habbo.roomevents.wired_setup.uibuilder.PresetManager;
   import com.sulake.habbo.roomevents.wired_setup.uibuilder.params.NumberInputParam;
   import com.sulake.habbo.roomevents.wired_setup.uibuilder.styles.WiredStyle;
   
   public class NumberInputPreset extends WiredUIPreset
   {
      
      private var _SafeStr_7485:_SafeCls_5959;
      
      private var _SafeStr_6589:ITextFieldWindow;
      
      private var _SafeStr_3101:NumberInputParam;
      
      private var _SafeStr_9050:int;
      
      private var _SafeStr_8943:int;
      
      private var _SafeStr_6956:String;
      
      private var _min:int;
      
      private var _SafeStr_8319:int;
      
      private var _SafeStr_7977:int;
      
      private var _SafeStr_8035:Boolean;
      
      private var _SafeStr_8332:int;
      
      private var _SafeStr_9259:Function;
      
      private var _ignoreListeners:Boolean = false;
      
      public function NumberInputPreset(param1:HabboUserDefinedRoomEvents, param2:PresetManager, param3:WiredStyle, param4:NumberInputParam)
      {
         super(param1,param2,param3);
         _SafeStr_7485 = param3.createTextInputView();
         _SafeStr_6589 = _SafeStr_7485.findChildByName("field") as ITextFieldWindow;
         _SafeStr_3101 = param4;
         _SafeStr_8332 = _SafeStr_7485.width - _SafeStr_6589.width;
         if(param4.width >= 0)
         {
            _SafeStr_7485.width = param4.width + _SafeStr_8332;
         }
         _SafeStr_6589.restrict = "0123456789" + (param4.min < 0 ? "\\-" : "") + (param4.precision > 0 ? ",." : "") + (param4.nonDecimalNotations ? "xba-fA-F" : "");
         _SafeStr_8035 = param4.endsWithFive;
         _min = _SafeStr_8035 ? param4.min * 5 : param4.min;
         _SafeStr_8319 = _SafeStr_8035 ? param4.max * 5 : param4.max;
         _SafeStr_7977 = param4.precision;
         setValue(param4.initialValue);
         _SafeStr_6589.addEventListener("WE_CHANGE",onTextChange);
      }
      
      private static function swapChars(param1:String, param2:int, param3:int) : String
      {
         var _loc5_:Array = param1.split("");
         var _loc4_:String = _loc5_[param2];
         _loc5_[param2] = _loc5_[param3];
         _loc5_[param3] = _loc4_;
         return _loc5_.join("");
      }
      
      private static function isValidInt(param1:String) : Boolean
      {
         var _loc2_:RegExp = /^-?\d+$/;
         return _loc2_.test(param1);
      }
      
      public function set onValueChange(param1:Function) : void
      {
         _SafeStr_9259 = param1;
      }
      
      private function displayValue(param1:int) : String
      {
         var _loc2_:String = param1.toString();
         if(_SafeStr_7977 > 0)
         {
            while(_loc2_.length < _SafeStr_7977 + 1)
            {
               _loc2_ = "0" + _loc2_;
            }
            _loc2_ = _loc2_.substring(0,_loc2_.length - _SafeStr_7977) + "." + _loc2_.substring(_loc2_.length - _SafeStr_7977);
            while(_loc2_.charAt(_loc2_.length - 1) == "0")
            {
               _loc2_ = _loc2_.substring(0,_loc2_.length - 1);
            }
            if(_loc2_.charAt(_loc2_.length - 1) == ".")
            {
               _loc2_ = _loc2_.substring(0,_loc2_.length - 1);
            }
         }
         return _loc2_;
      }
      
      private function setValue(param1:int) : void
      {
         _ignoreListeners = true;
         _SafeStr_9050 = param1;
         _SafeStr_8943 = param1;
         _SafeStr_6956 = displayValue(_SafeStr_8035 ? param1 * 5 : param1);
         _SafeStr_6589.text = _SafeStr_6956;
         _ignoreListeners = false;
      }
      
      public function set value(param1:int) : void
      {
         setValue(param1);
      }
      
      public function reset() : void
      {
         setValue(_SafeStr_3101.initialValue);
      }
      
      private function onTextChange(param1:_SafeCls_5966) : void
      {
         var _loc2_:int = 0;
         if(_ignoreListeners)
         {
            return;
         }
         var _loc7_:String = _SafeStr_6589.text;
         if(_loc7_ == "" || _loc7_ == "-" && _SafeStr_3101.min < 0)
         {
            return;
         }
         if(_SafeStr_3101.nonDecimalNotations && (_loc7_.indexOf("0b") == 0 || _loc7_.indexOf("0x") == 0))
         {
            _loc2_ = _loc7_.indexOf("0b") == 0 ? parseInt(_loc7_.substr(2),2) : parseInt(_loc7_.substr(2),16);
            setValidValueAndNotify(_loc2_ < _min ? _min : (_loc2_ > _SafeStr_8319 ? _SafeStr_8319 : _loc2_));
            return;
         }
         var _loc8_:String = _loc7_.replace(",",".");
         if(_SafeStr_7977 > 0)
         {
            if(_loc8_.charAt(_loc8_.length - 1) == ".")
            {
               _loc8_ = _loc8_.substring(0,_loc8_.length - 1);
            }
            var _loc3_:RegExp = /^-?([0-9]*[.])?[0-9]+$/;
            if(!null.test(_loc8_))
            {
               _ignoreListeners = true;
               _SafeStr_6589.text = _SafeStr_6956;
               _ignoreListeners = false;
               return;
            }
            var _loc4_:int = 0;
            while(0 < _SafeStr_7977)
            {
               var _loc5_:int = int(_loc8_.indexOf("."));
               if(_loc5_ == -1)
               {
                  _loc8_ += "0";
               }
               else
               {
                  _loc8_ = swapChars(_loc8_,0,0 + 1);
                  if(_loc8_.charAt(_loc8_.length - 1) == ".")
                  {
                     _loc8_ = _loc8_.substring(0,_loc8_.length - 1);
                  }
               }
               _loc4_++;
            }
         }
         var _loc6_:ITextFieldWindow = _SafeStr_6589;
         if(_SafeStr_8035 && _loc8_.charAt(_loc8_.length - 1) != "0" && _loc8_.charAt(_loc8_.length - 1) != "5")
         {
            _loc6_.text = _SafeStr_6956;
            return;
         }
         _loc2_ = int(_loc8_);
         if(!isNaN(_loc2_) && isValidInt(_loc8_))
         {
            if(String(_loc2_).length <= String(_SafeStr_3101.min).length && _loc2_ < _SafeStr_3101.min && String(_SafeStr_3101.max).length > String(_SafeStr_3101.min).length)
            {
               return;
            }
            if(_loc2_ >= _min && _loc2_ <= _SafeStr_8319)
            {
               _SafeStr_6956 = _loc6_.text;
            }
            else if(_loc2_ < _min)
            {
               _loc2_ = _min;
               _SafeStr_6956 = displayValue(_min);
               _loc6_.text = _SafeStr_6956;
            }
            else
            {
               _loc2_ = _SafeStr_8319;
               _SafeStr_6956 = displayValue(_SafeStr_8319);
               _loc6_.text = _SafeStr_6956;
            }
            setValidValueAndNotify(_SafeStr_8035 ? _loc2_ / 5 : _loc2_);
         }
         else
         {
            _loc6_.text = _SafeStr_6956;
         }
      }
      
      private function setValidValueAndNotify(param1:int) : void
      {
         _SafeStr_8943 = param1;
         if(_SafeStr_9259 != null)
         {
            _SafeStr_9259(param1);
         }
      }
      
      public function get value() : int
      {
         return _SafeStr_8943;
      }
      
      public function get number() : Number
      {
         return Number(_SafeStr_6956);
      }
      
      override public function hasStaticWidth() : Boolean
      {
         return _SafeStr_3101.width >= 0;
      }
      
      override public function get staticWidth() : int
      {
         if(_SafeStr_3101.width >= 0)
         {
            return _SafeStr_3101.width + _SafeStr_8332;
         }
         throw new Exception("Number input with -1 width has no static width");
      }
      
      override public function resizeToWidth(param1:int) : void
      {
         super.resizeToWidth(param1);
         var _loc2_:int = int(_SafeStr_3101.width >= 0 ? _SafeStr_3101.width + _SafeStr_8332 : param1);
         _SafeStr_7485.width = _loc2_;
      }
      
      override public function get window() : _SafeCls_5959
      {
         return _SafeStr_7485;
      }
      
      override public function dispose() : void
      {
         if(disposed)
         {
            return;
         }
         super.dispose();
         _SafeStr_7485.dispose();
         _SafeStr_7485 = null;
         _SafeStr_3101 = null;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_5959 = "_-02Z"
 * @identifier _SafeCls_5966 = "_-YT"
 * @identifier _SafeStr_3101 = "_-rJ"
 * @identifier _SafeStr_6589 = "_-c11"
 * @identifier _SafeStr_6956 = "_-52K"
 * @identifier _SafeStr_7485 = "_-v1e"
 * @identifier _SafeStr_7977 = "_-6E"
 * @identifier _SafeStr_8035 = "_-N1K"
 * @identifier _SafeStr_8319 = "_-21h"
 * @identifier _SafeStr_8332 = "_-01J"
 * @identifier _SafeStr_8943 = "_-Jk"
 * @identifier _SafeStr_9050 = "_-G2N"
 * @identifier _SafeStr_9259 = "_-21j"
 */
