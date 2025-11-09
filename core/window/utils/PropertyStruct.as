package com.sulake.core.window.utils
{
   import com.sulake.core.utils._SafeCls_58;
   import flash.geom.Point;
   import flash.geom.Rectangle;
   import flash.utils.getQualifiedClassName;
   
   public class PropertyStruct
   {
      
      public static const _SafeStr_10231:String = "hex";
      
      public static const INT:String = "int";
      
      public static const _SafeStr_10166:String = "uint";
      
      public static const NUMBER:String = "Number";
      
      public static const BOOLEAN:String = "Boolean";
      
      public static const STRING:String = "String";
      
      public static const _SafeStr_10164:String = "Point";
      
      public static const RECTANGLE:String = "Rectangle";
      
      public static const ARRAY:String = "Array";
      
      public static const MAP:String = "Map";
      
      private var _key:String;
      
      private var _value:Object;
      
      private var _SafeStr_2391:String;
      
      private var _SafeStr_8903:Boolean;
      
      private var _SafeStr_10141:Boolean;
      
      private var _SafeStr_8677:Array;
      
      public function PropertyStruct(param1:String, param2:Object, param3:String, param4:Boolean = false, param5:Array = null)
      {
         super();
         _key = param1;
         _value = param2;
         _SafeStr_2391 = param3;
         _SafeStr_8903 = param4;
         _SafeStr_10141 = param3 == "Map" || param3 == "Array" || param3 == "Point" || param3 == "Rectangle";
         _SafeStr_8677 = param5;
      }
      
      public function get key() : String
      {
         return _key;
      }
      
      public function get value() : Object
      {
         return _value;
      }
      
      public function get type() : String
      {
         return _SafeStr_2391;
      }
      
      public function get valid() : Boolean
      {
         return _SafeStr_8903;
      }
      
      public function get range() : Array
      {
         return _SafeStr_8677;
      }
      
      public function withNameSpace(param1:String) : PropertyStruct
      {
         return new PropertyStruct(param1 + ":" + _key,_value,_SafeStr_2391,_SafeStr_8903,_SafeStr_8677);
      }
      
      public function withoutNameSpace() : PropertyStruct
      {
         return new PropertyStruct(_key.replace(/.*:/,""),_value,_SafeStr_2391,_SafeStr_8903,_SafeStr_8677);
      }
      
      public function withValue(param1:Object) : PropertyStruct
      {
         var _loc5_:* = true;
         switch(_SafeStr_2391)
         {
            case "uint":
            case "hex":
               _loc5_ = uint(_value) != uint(param1);
               break;
            case "int":
               _loc5_ = int(_value) != int(param1);
               break;
            case "Number":
               _loc5_ = Number(_value) != Number(param1);
               break;
            case "Boolean":
               _loc5_ = Boolean(_value) != Boolean(param1);
               break;
            case "String":
               _loc5_ = String(_value) != String(param1);
               break;
            case "Array":
               var _loc2_:Array = _value as Array;
               var _loc3_:Array = param1 as Array;
         }
         if(_loc5_)
         {
            return new PropertyStruct(_key,param1,type,true,_SafeStr_8677);
         }
         return this;
      }
      
      public function toString() : String
      {
         switch(_SafeStr_2391)
         {
            case "hex":
               return "0x" + uint(_value).toString(16);
            case "Boolean":
               return Boolean(_value) == true ? "true" : "false";
            case "Point":
               return "Point(" + Point(_value).x + ", " + Point(_value).y + ")";
            case "Rectangle":
               return "Rectangle(" + Rectangle(_value).x + ", " + Rectangle(_value).y + ", " + Rectangle(_value).width + ", " + Rectangle(_value).height + ")";
            default:
               return String(value);
         }
      }
      
      public function toXMLString() : String
      {
         var _loc4_:int = 0;
         var _loc3_:String = null;
         var _loc5_:_SafeCls_58 = null;
         var _loc2_:Array = null;
         switch(_SafeStr_2391)
         {
            case "Map":
               _loc5_ = _value as _SafeCls_58;
               _loc3_ = "<var key=\"" + _key + "\">\r<value>\r<" + _SafeStr_2391 + ">\r";
               _loc4_ = 0;
               while(_loc4_ < _loc5_.length)
               {
                  _loc3_ += "<var key=\"" + _loc5_.getKey(_loc4_) + "\" value=\"" + _loc5_.getWithIndex(_loc4_) + "\" type=\"" + getQualifiedClassName(_loc5_.getWithIndex(_loc4_)) + "\" />\r";
                  _loc4_++;
               }
               _loc3_ += "</" + _SafeStr_2391 + ">\r</value>\r</var>";
               break;
            case "Array":
               _loc2_ = _value as Array;
               _loc3_ = "<var key=\"" + _key + "\">\r<value>\r<" + _SafeStr_2391 + ">\r";
               _loc4_ = 0;
               while(_loc4_ < _loc2_.length)
               {
                  _loc3_ += "<var key=\"" + String(_loc4_) + "\" value=\"" + _loc2_[_loc4_] + "\" type=\"" + getQualifiedClassName(_loc2_[_loc4_]) + "\" />\r";
                  _loc4_++;
               }
               _loc3_ += "</" + _SafeStr_2391 + ">\r</value>\r</var>";
               break;
            case "Point":
               var _loc6_:Point = _value as Point;
               _loc3_ = "<var key=\"" + _key + "\">\r<value>\r<" + _SafeStr_2391 + ">\r";
               _loc3_ += "<var key=\"x\" value=\"" + null.x + "\" type=\"" + "int" + "\" />\r";
               _loc3_ += "<var key=\"y\" value=\"" + null.y + "\" type=\"" + "int" + "\" />\r";
               _loc3_ += "</" + _SafeStr_2391 + ">\r</value>\r</var>";
               break;
            case "Rectangle":
               var _loc1_:Rectangle = _value as Rectangle;
               _loc3_ = "<var key=\"" + _key + "\">\r<value>\r<" + _SafeStr_2391 + ">\r";
               _loc3_ += "<var key=\"x\" value=\"" + null.x + "\" type=\"" + "int" + "\" />\r";
               _loc3_ += "<var key=\"y\" value=\"" + null.y + "\" type=\"" + "int" + "\" />\r";
               _loc3_ += "<var key=\"width\" value=\"" + null.width + "\" type=\"" + "int" + "\" />\r";
               _loc3_ += "<var key=\"height\" value=\"" + null.height + "\" type=\"" + "int" + "\" />\r";
               _loc3_ += "</" + _SafeStr_2391 + ">\r</value>\r</var>";
               break;
            case "hex":
               _loc3_ = "<var key=\"" + _key + "\" value=\"" + "0x" + uint(_value).toString(16) + "\" type=\"" + _SafeStr_2391 + "\" />";
               break;
            default:
               _loc3_ = "<var key=\"" + _key + "\" value=\"" + _value + "\" type=\"" + _SafeStr_2391 + "\" />";
         }
         return _loc3_;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_58 = "_-jO"
 * @identifier _SafeStr_2391 = "_-E2f"
 * @identifier _SafeStr_8677 = "_-22r"
 * @identifier _SafeStr_8903 = "_-K24"
 * @identifier _SafeStr_10141 = "_-t1w"
 * @identifier _SafeStr_10164 = "_-S4"
 * @identifier _SafeStr_10166 = "_-E2S"
 * @identifier _SafeStr_10231 = "_-t1o"
 */
