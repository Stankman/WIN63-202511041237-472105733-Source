package com.sulake.core.window.components
{
   import com.sulake.core.window.WindowContext;
   import com.sulake.core.window.WindowController;
   import com.sulake.core.window._SafeCls_5959;
   import com.sulake.core.window.events._SafeCls_5966;
   import com.sulake.core.window.utils.PropertyStruct;
   import flash.geom.Rectangle;
   
   public class SelectorListController extends SelectorController implements ISelectorListWindow
   {
      
      protected var _SafeStr_6993:int = 0;
      
      private var _SafeStr_8911:Boolean = false;
      
      private var _SafeStr_7806:Boolean;
      
      public function SelectorListController(param1:String, param2:uint, param3:uint, param4:uint, param5:WindowContext, param6:Rectangle, param7:_SafeCls_5959, param8:Function = null, param9:Array = null, param10:Array = null, param11:uint = 0)
      {
         super(param1,param2,param3,param4,param5,param6,param7,param8,param9,param10,param11);
         _SafeStr_9475 = false;
      }
      
      public function get spacing() : int
      {
         return _SafeStr_6993;
      }
      
      public function set spacing(param1:int) : void
      {
         _SafeStr_6993 = param1;
         updateSelectableRegion();
      }
      
      override public function update(param1:WindowController, param2:_SafeCls_5966) : Boolean
      {
         if(param2.type == "WE_CHILD_ADDED")
         {
            updateSelectableRegion();
         }
         else if(param2.type == "WE_CHILD_RESIZED")
         {
            updateSelectableRegion();
         }
         else if(param2.type == "WE_CHILD_RELOCATED")
         {
            updateSelectableRegion();
         }
         else if(param2.type == "WE_CHILD_REMOVED")
         {
            updateSelectableRegion();
         }
         return super.update(param1,param2);
      }
      
      private function updateSelectableRegion() : void
      {
         if(_SafeStr_8911)
         {
            return;
         }
         _SafeStr_8911 = true;
         var _loc2_:uint = numSelectables;
         var _loc1_:int = 0;
         var _loc3_:uint = 0;
         while(0 < _loc2_)
         {
            var _loc4_:_SafeCls_5959 = getSelectableAt(0);
            if(_SafeStr_7806)
            {
               null.y = _loc1_;
               _loc1_ += null.height + _SafeStr_6993;
            }
            else
            {
               null.x = _loc1_;
               _loc1_ += null.width + _SafeStr_6993;
            }
            _loc3_ = 0 + 1;
         }
         _SafeStr_8911 = false;
      }
      
      override public function get properties() : Array
      {
         var _loc1_:Array = super.properties;
         _loc1_.push(createProperty("spacing",_SafeStr_6993));
         _loc1_.push(createProperty("vertical",_SafeStr_7806));
         return _loc1_;
      }
      
      override public function set properties(param1:Array) : void
      {
         for each(var _loc2_ in param1)
         {
            switch(_loc2_.key)
            {
               case "spacing":
                  if(_loc2_.value != _SafeStr_6993)
                  {
                     spacing = _loc2_.value as int;
                  }
                  break;
               case "vertical":
                  if(_loc2_.value != _SafeStr_7806)
                  {
                     vertical = _loc2_.value as Boolean;
                  }
            }
         }
         super.properties = param1;
      }
      
      public function get vertical() : Boolean
      {
         return _SafeStr_7806;
      }
      
      public function set vertical(param1:Boolean) : void
      {
         _SafeStr_7806 = param1;
         updateSelectableRegion();
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_5959 = "_-02Z"
 * @identifier _SafeCls_5966 = "_-YT"
 * @identifier _SafeStr_6993 = "_-Fo"
 * @identifier _SafeStr_7806 = "_-n1l"
 * @identifier _SafeStr_8911 = "_-L2p"
 * @identifier _SafeStr_9475 = "_-K2b"
 */
