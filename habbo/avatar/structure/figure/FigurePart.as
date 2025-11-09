package com.sulake.habbo.avatar.structure.figure
{
   public class FigurePart implements _SafeCls_6246
   {
      
      private var _SafeStr_2485:int;
      
      private var _SafeStr_2391:String;
      
      private var _SafeStr_9899:int = -1;
      
      private var _SafeStr_9969:int;
      
      private var _index:int;
      
      private var _SafeStr_9619:int = -1;
      
      public function FigurePart(param1:XML)
      {
         super();
         _SafeStr_2485 = parseInt(param1.@id);
         _SafeStr_2391 = String(param1.@type);
         _index = parseInt(param1.@index);
         _SafeStr_9969 = parseInt(param1.@colorindex);
         var _loc2_:String = param1.@palettemapid;
         if(_loc2_ != "")
         {
            _SafeStr_9619 = int(_loc2_);
         }
         var _loc3_:String = param1.@breed;
         if(_loc3_ != "")
         {
            _SafeStr_9899 = int(_loc3_);
         }
      }
      
      public function dispose() : void
      {
      }
      
      public function get id() : int
      {
         return _SafeStr_2485;
      }
      
      public function get type() : String
      {
         return _SafeStr_2391;
      }
      
      public function get breed() : int
      {
         return _SafeStr_9899;
      }
      
      public function get colorLayerIndex() : int
      {
         return _SafeStr_9969;
      }
      
      public function get index() : int
      {
         return _index;
      }
      
      public function get paletteMap() : int
      {
         return _SafeStr_9619;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_6246 = "_-Z6"
 * @identifier _SafeStr_2391 = "_-E2f"
 * @identifier _SafeStr_2485 = "_-O1N"
 * @identifier _SafeStr_9619 = "_-E20"
 * @identifier _SafeStr_9899 = "_-Kl"
 * @identifier _SafeStr_9969 = "_-K2n"
 */
