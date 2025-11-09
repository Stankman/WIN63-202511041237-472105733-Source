package com.sulake.habbo.avatar.structure.figure
{
   public class FigurePartSet implements _SafeCls_6039
   {
      
      private var _SafeStr_2391:String;
      
      private var _SafeStr_2485:int;
      
      private var _SafeStr_2253:String;
      
      private var _SafeStr_3333:int;
      
      private var _SafeStr_8292:Boolean;
      
      private var _SafeStr_3695:Boolean;
      
      private var _SafeStr_6853:Array;
      
      private var _hiddenLayers:Array;
      
      private var _SafeStr_9632:Boolean;
      
      private var _SafeStr_3494:Boolean;
      
      public function FigurePartSet(param1:XML, param2:String)
      {
         super();
         _SafeStr_2391 = param2;
         _SafeStr_2485 = parseInt(param1.@id);
         _SafeStr_2253 = String(param1.@gender);
         _SafeStr_3333 = parseInt(param1.@club);
         _SafeStr_8292 = Boolean(parseInt(param1.@colorable));
         _SafeStr_3695 = Boolean(parseInt(param1.@selectable));
         _SafeStr_9632 = Boolean(parseInt(param1.@preselectable));
         _SafeStr_3494 = Boolean(parseInt(param1.@sellable));
         _SafeStr_6853 = [];
         _hiddenLayers = [];
         for each(var _loc4_ in param1.part)
         {
            var _loc3_:FigurePart = new FigurePart(_loc4_);
            var _loc5_:int = indexOfPartType(null);
            if(_loc5_ != -1)
            {
               _SafeStr_6853.splice(0,0,null);
            }
            else
            {
               _SafeStr_6853.push(null);
            }
         }
         for each(var _loc6_ in param1.hiddenlayers.layer)
         {
            _hiddenLayers.push(String(_loc6_.@parttype));
         }
      }
      
      public function dispose() : void
      {
         for each(var _loc1_ in _SafeStr_6853)
         {
            _loc1_.dispose();
         }
         _SafeStr_6853 = null;
         _hiddenLayers = null;
      }
      
      private function indexOfPartType(param1:FigurePart) : int
      {
         var _loc3_:int = 0;
         var _loc2_:FigurePart = null;
         _loc3_ = 0;
         while(_loc3_ < _SafeStr_6853.length)
         {
            _loc2_ = _SafeStr_6853[_loc3_];
            if(_loc2_.type == param1.type && _loc2_.index < param1.index)
            {
               return _loc3_;
            }
            _loc3_++;
         }
         return -1;
      }
      
      public function getPart(param1:String, param2:int) : _SafeCls_6246
      {
         for each(var _loc3_ in _SafeStr_6853)
         {
            if(_loc3_.type == param1 && _loc3_.id == param2)
            {
               return _loc3_;
            }
         }
         return null;
      }
      
      public function get type() : String
      {
         return _SafeStr_2391;
      }
      
      public function get id() : int
      {
         return _SafeStr_2485;
      }
      
      public function get gender() : String
      {
         return _SafeStr_2253;
      }
      
      public function get clubLevel() : int
      {
         return _SafeStr_3333;
      }
      
      public function get isColorable() : Boolean
      {
         return _SafeStr_8292;
      }
      
      public function get isSelectable() : Boolean
      {
         return _SafeStr_3695;
      }
      
      public function get parts() : Array
      {
         return _SafeStr_6853;
      }
      
      public function get hiddenLayers() : Array
      {
         return _hiddenLayers;
      }
      
      public function get isPreSelectable() : Boolean
      {
         return _SafeStr_9632;
      }
      
      public function get isSellable() : Boolean
      {
         return _SafeStr_3494;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_6039 = "_-BW"
 * @identifier _SafeCls_6246 = "_-Z6"
 * @identifier _SafeStr_2253 = "_-qV"
 * @identifier _SafeStr_2391 = "_-E2f"
 * @identifier _SafeStr_2485 = "_-O1N"
 * @identifier _SafeStr_3333 = "_-l1B"
 * @identifier _SafeStr_3494 = "_-31K"
 * @identifier _SafeStr_3695 = "_-Z1r"
 * @identifier _SafeStr_6853 = "_-fE"
 * @identifier _SafeStr_8292 = "_-hN"
 * @identifier _SafeStr_9632 = "_-QH"
 */
