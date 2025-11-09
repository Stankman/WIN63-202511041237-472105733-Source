package com.sulake.habbo.window.widgets
{
   import com.sulake.core.runtime._SafeCls_75;
   import com.sulake.core.window._SafeCls_5986;
   import com.sulake.core.window.components.ITextWindow;
   import com.sulake.core.window.components._SafeCls_6062;
   import com.sulake.core.window.iterators.EmptyIterator;
   import com.sulake.core.window.utils.IIterator;
   import com.sulake.core.window.utils.PropertyStruct;
   import com.sulake.habbo.window.HabboWindowManagerComponent;
   
   public class RunningNumberWidget implements IRunningNumberWidget, _SafeCls_75
   {
      
      public static const TYPE:String = "running_number";
      
      private static const NUMBER_KEY:String = "running_number:number";
      
      private static const _SafeStr_10829:String = "running_number:digits";
      
      private static const COLOR_STYLE_KEY:String = "running_number:color_style";
      
      private static const _SafeStr_10464:String = "running_number:update_frequency";
      
      private static const NUMBER_DEFAULT:PropertyStruct = new PropertyStruct("running_number:number",0,"int");
      
      private static const DIGITS_DEFAULT:PropertyStruct = new PropertyStruct("running_number:digits",8,"uint");
      
      private static const COLOR_STYLE_DEFAULT:PropertyStruct = new PropertyStruct("running_number:color_style",0,"int");
      
      private static const UPDATE_FREQUENCY_DEFAULT:PropertyStruct = new PropertyStruct("running_number:update_frequency",50,"int");
      
      private var _disposed:Boolean;
      
      private var _SafeStr_6691:_SafeCls_6062;
      
      private var _windowManager:HabboWindowManagerComponent;
      
      private var _SafeStr_2622:_SafeCls_5986;
      
      private var _SafeStr_8935:int = int(COLOR_STYLE_DEFAULT.value);
      
      private var _SafeStr_8607:uint = uint(DIGITS_DEFAULT.value);
      
      private var _SafeStr_7629:int = int(UPDATE_FREQUENCY_DEFAULT.value);
      
      private var _newNumber:int = int(NUMBER_DEFAULT.value);
      
      private var _displayedNumber:Number = 0;
      
      private var _millisSinceLastUpdate:uint = 0;
      
      public function RunningNumberWidget(param1:_SafeCls_6062, param2:HabboWindowManagerComponent)
      {
         super();
         _SafeStr_6691 = param1;
         _windowManager = param2;
         _SafeStr_2622 = _windowManager.buildFromXML(_windowManager.assets.getAssetByName("running_number_xml").content as XML) as _SafeCls_5986;
         _windowManager.registerUpdateReceiver(this,_SafeStr_7629);
         _SafeStr_6691.setParamFlag(147456);
         _SafeStr_6691.rootWindow = _SafeStr_2622;
      }
      
      public function dispose() : void
      {
         if(!_disposed)
         {
            if(_SafeStr_2622 != null)
            {
               _SafeStr_2622.dispose();
               _SafeStr_2622 = null;
            }
            if(_SafeStr_6691 != null)
            {
               _SafeStr_6691.rootWindow = null;
               _SafeStr_6691 = null;
            }
            _windowManager.removeUpdateReceiver(this);
            _windowManager = null;
            _disposed = true;
         }
      }
      
      public function get disposed() : Boolean
      {
         return _disposed;
      }
      
      public function get properties() : Array
      {
         var _loc1_:Array = [];
         if(_disposed)
         {
            return _loc1_;
         }
         _loc1_.push(NUMBER_DEFAULT.withValue(colorStyle));
         _loc1_.push(COLOR_STYLE_DEFAULT.withValue(colorStyle));
         _loc1_.push(DIGITS_DEFAULT.withValue(digits));
         _loc1_.push(UPDATE_FREQUENCY_DEFAULT.withValue(updateFrequency));
         return _loc1_;
      }
      
      public function set properties(param1:Array) : void
      {
         if(_disposed)
         {
            return;
         }
         for each(var _loc2_ in param1)
         {
            switch(_loc2_.key)
            {
               case "running_number:number":
                  number = int(_loc2_.value);
                  break;
               case "running_number:digits":
                  digits = uint(_loc2_.value);
                  break;
               case "running_number:color_style":
                  colorStyle = int(_loc2_.value);
                  break;
               case "running_number:update_frequency":
                  updateFrequency = int(_loc2_.value);
            }
         }
      }
      
      public function get iterator() : IIterator
      {
         return EmptyIterator.INSTANCE;
      }
      
      public function update(param1:uint) : void
      {
         if(_displayedNumber < number)
         {
            _millisSinceLastUpdate += param1;
            if(_millisSinceLastUpdate > _SafeStr_7629)
            {
               _displayedNumber = Math.min(_newNumber,_displayedNumber + _millisSinceLastUpdate / _SafeStr_7629);
               _millisSinceLastUpdate -= _SafeStr_7629;
            }
            fieldValue = _displayedNumber;
         }
      }
      
      private function set fieldValue(param1:uint) : void
      {
         var _loc3_:String = param1.toString();
         while(_loc3_.length < _SafeStr_8607)
         {
            _loc3_ = "0" + _loc3_;
         }
         var _loc2_:ITextWindow = ITextWindow(_SafeStr_2622.findChildByName("number_field"));
         _loc2_.text = _loc3_;
         _loc2_.invalidate();
      }
      
      public function get digits() : uint
      {
         return _SafeStr_8607;
      }
      
      public function set digits(param1:uint) : void
      {
         _SafeStr_8607 = param1;
      }
      
      public function get colorStyle() : int
      {
         return _SafeStr_8935;
      }
      
      public function set colorStyle(param1:int) : void
      {
         _SafeStr_8935 = param1;
      }
      
      public function get updateFrequency() : int
      {
         return _SafeStr_7629;
      }
      
      public function set updateFrequency(param1:int) : void
      {
         _SafeStr_7629 = param1;
      }
      
      public function get number() : int
      {
         return _newNumber;
      }
      
      public function set number(param1:int) : void
      {
         _newNumber = param1;
      }
      
      public function set initialNumber(param1:int) : void
      {
         _displayedNumber = param1;
         _newNumber = param1;
         fieldValue = _displayedNumber;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_75 = "_-5a"
 * @identifier _SafeCls_5986 = "_-Ru"
 * @identifier _SafeCls_6062 = "_-I1g"
 * @identifier _SafeStr_2622 = "_-w1N"
 * @identifier _SafeStr_6691 = "_-f10"
 * @identifier _SafeStr_7629 = "_-lV"
 * @identifier _SafeStr_8607 = "_-v8"
 * @identifier _SafeStr_8935 = "_-eA"
 * @identifier _SafeStr_10464 = "_-92d"
 * @identifier _SafeStr_10829 = "_-6D"
 */
