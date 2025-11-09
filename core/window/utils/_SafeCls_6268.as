package com.sulake.core.window.utils
{
   import com.sulake.core.runtime.events.EventDispatcherWrapper;
   import com.sulake.core.utils._SafeCls_58;
   import flash.events.Event;
   import flash.events.IEventDispatcher;
   import flash.text.StyleSheet;
   
   public class _SafeCls_6268
   {
      
      public static const REGULAR:String = "regular";
      
      public static const ITALIC:String = "italic";
      
      public static const BOLD:String = "bold";
      
      private static var _SafeStr_6682:_SafeCls_58;
      
      private static var _SafeStr_7721:Array;
      
      private static var _SafeStr_2272:IEventDispatcher;
      
      private static const TAG_OPEN:String = "{";
      
      private static const TAG_CLOSE:String = "}";
      
      private static const CMT_OPEN:String = "/*";
      
      private static const CMT_CLOSE:String = "*/";
      
      init();
      
      public function _SafeCls_6268()
      {
         super();
      }
      
      public static function get events() : IEventDispatcher
      {
         return _SafeStr_2272;
      }
      
      private static function init() : void
      {
         _SafeStr_6682 = new _SafeCls_58();
         _SafeStr_7721 = [];
         _SafeStr_2272 = new EventDispatcherWrapper();
         var _loc1_:_SafeCls_6242 = new _SafeCls_6242();
         null.name = "regular";
         null.color = 0;
         null.fontSize = "9";
         null.fontFamily = "Courier";
         null.fontStyle = "normal";
         null.fontWeight = "normal";
         _SafeStr_6682[null.name] = null;
         _SafeStr_7721.push(null.name);
         _loc1_ = new _SafeCls_6242();
         null.name = "italic";
         null.color = 0;
         null.fontSize = "9";
         null.fontFamily = "Courier";
         null.fontStyle = "italic";
         null.fontWeight = "normal";
         _SafeStr_6682[null.name] = null;
         _SafeStr_7721.push(null.name);
         _loc1_ = new _SafeCls_6242();
         null.name = "bold";
         null.color = 0;
         null.fontSize = "9";
         null.fontFamily = "Courier";
         null.fontStyle = "normal";
         null.fontWeight = "bold";
         _SafeStr_6682[null.name] = null;
         _SafeStr_7721.push(null.name);
      }
      
      public static function getStyle(param1:String) : _SafeCls_6242
      {
         return _SafeStr_6682[param1];
      }
      
      public static function getStyleWithIndex(param1:int) : _SafeCls_6242
      {
         return _SafeStr_6682.getWithIndex(param1);
      }
      
      public static function setStyle(param1:String, param2:_SafeCls_6242) : void
      {
         var _loc3_:* = !_SafeStr_6682.hasKey(param1);
         param2.name = param1;
         _SafeStr_6682[param1] = param2;
         if(_loc3_)
         {
            _SafeStr_7721.push(param1);
            _SafeStr_2272.dispatchEvent(new Event("added"));
         }
         else
         {
            _SafeStr_2272.dispatchEvent(new Event("change"));
         }
      }
      
      public static function setStyles(param1:Array, param2:Boolean = false) : void
      {
         var _loc3_:Array = null;
         if(param2)
         {
            _loc3_ = [_SafeStr_6682["regular"],_SafeStr_6682["italic"],_SafeStr_6682["bold"]];
            _SafeStr_6682.reset();
            _SafeStr_6682["regular"] = _loc3_[0];
            _SafeStr_6682["italic"] = _loc3_[1];
            _SafeStr_6682["bold"] = _loc3_[2];
         }
         var _loc4_:int = int(_SafeStr_6682.length);
         for each(var _loc5_ in param1)
         {
            _SafeStr_6682[_loc5_.name] = _loc5_;
            if(_SafeStr_7721.indexOf(_loc5_.name) == -1)
            {
               _SafeStr_7721.push(_loc5_.name);
            }
         }
         _SafeStr_2272.dispatchEvent(new Event("change"));
         if(_SafeStr_6682.length != _loc4_)
         {
            _SafeStr_2272.dispatchEvent(new Event("added"));
         }
      }
      
      public static function findMatchingTextStyle(param1:String) : _SafeCls_6242
      {
         var _loc3_:_SafeCls_6242 = parseCSS(param1)[0] as _SafeCls_6242;
         if(_loc3_)
         {
            var _loc2_:_SafeCls_6242 = _SafeStr_6682[_loc3_.name];
         }
         return null;
      }
      
      public static function enumerateStyles() : Array
      {
         var _loc3_:int = 0;
         var _loc1_:Array = [];
         var _loc2_:int = int(_SafeStr_6682.length);
         _loc3_ = 0;
         while(_loc3_ < _loc2_)
         {
            _loc1_.push(_SafeStr_6682.getWithIndex(_loc3_));
            _loc3_++;
         }
         return _loc1_;
      }
      
      public static function enumerateStyleNames() : Array
      {
         return _SafeStr_6682.getKeys();
      }
      
      public static function getStyleNameArrayRef() : Array
      {
         return _SafeStr_7721;
      }
      
      public static function parseCSS(param1:String) : Array
      {
         var _loc7_:Object = null;
         var _loc6_:_SafeCls_6242 = null;
         var _loc5_:StyleSheet = new StyleSheet();
         _loc5_.parseCSS(param1);
         var _loc3_:Array = parseStyleNamesFromCSS(param1);
         var _loc2_:Array = [];
         for each(var _loc4_ in _loc3_)
         {
            _loc7_ = _loc5_.getStyle(_loc4_);
            _loc6_ = new _SafeCls_6242();
            _loc6_.name = _loc4_;
            _loc6_.color = _loc7_.color ? uint(String(_loc7_.color).replace("#","0x")) : null;
            _loc6_.fontFamily = _loc7_.fontFamily ? _loc7_.fontFamily : null;
            _loc6_.fontSize = _loc7_.fontSize ? parseInt(String(_loc7_.fontSize)) : null;
            _loc6_.fontStyle = _loc7_.fontStyle ? _loc7_.fontStyle : null;
            _loc6_.fontWeight = _loc7_.fontWeight ? _loc7_.fontWeight : null;
            _loc6_.kerning = _loc7_.kerning ? _loc7_.kerning == "true" : null;
            _loc6_.leading = _loc7_.leading ? parseInt(String(_loc7_.leading)) : null;
            _loc6_.letterSpacing = _loc7_.letterSpacing ? parseInt(_loc7_.letterSpacing.toString()) : null;
            _loc6_.textDecoration = _loc7_.textDecoration ? _loc7_.textDecoration : null;
            _loc6_.textIndent = _loc7_.textIndent ? parseInt(_loc7_.textIndent.toString()) : null;
            _loc6_.antiAliasType = _loc7_.antiAliasType ? _loc7_.antiAliasType : null;
            _loc6_.sharpness = _loc7_.sharpness ? parseInt(_loc7_.sharpness) : null;
            _loc6_.thickness = _loc7_.thickness ? parseInt(_loc7_.thickness) : null;
            _loc6_.etchingColor = _loc7_.etchingColor ? uint(String(_loc7_.etchingColor).replace("#","0x")) : null;
            _loc6_.etchingPosition = _loc7_.etchingPosition ? String(_loc7_.etchingPosition) : null;
            _loc2_.push(_loc6_);
         }
         return _loc2_;
      }
      
      private static function parseStyleNamesFromCSS(param1:String) : Array
      {
         var _loc2_:Array = [];
         var _loc3_:* = param1;
         _loc3_ = _loc3_.split("\t").join("");
         _loc3_ = _loc3_.split("\n").join("");
         _loc3_ = _loc3_.split("\r").join("");
         var _loc4_:Array = _loc3_.split("}");
         if(countSubStrings(param1,"{") != countSubStrings(param1,"}"))
         {
            throw new Error("Mismatching amount of \"{\" versus \"}\", please check the CSS!");
         }
         for each(var _loc5_ in _loc4_)
         {
            while(_loc5_.indexOf("/*") == 0)
            {
               _loc5_ = _loc5_.substring(_loc5_.indexOf("*/") + 2,_loc5_.length);
            }
            _loc5_ = _loc5_.slice(0,_loc5_.indexOf("{")).split(" ").join("");
            if(_loc5_.length)
            {
               _loc2_.push(_loc5_);
            }
         }
         return _loc2_;
      }
      
      private static function countSubStrings(param1:String, param2:String) : int
      {
         var _loc3_:int = 0;
         var _loc4_:int = 0;
         while(true)
         {
            _loc4_ = int(param1.indexOf(param2,_loc4_));
            if(_loc4_ == -1)
            {
               break;
            }
            _loc4_++;
            _loc3_++;
         }
         return _loc3_;
      }
      
      public static function toString() : String
      {
         var _loc2_:Array = enumerateStyles();
         var _loc1_:String = "";
         for each(var _loc3_ in _loc2_)
         {
            _loc1_ += _loc3_.toString() + "\n\n";
         }
         return _loc1_;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_58 = "_-jO"
 * @identifier _SafeCls_6242 = "_-3Q"
 * @identifier _SafeCls_6268 = "_-G2b"
 * @identifier _SafeStr_2272 = "_-M2C"
 * @identifier _SafeStr_6682 = "_-Zl"
 * @identifier _SafeStr_7721 = "_-EK"
 */
