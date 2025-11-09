package com.sulake.core.window.components
{
   import com.sulake.core.window.WindowContext;
   import com.sulake.core.window.WindowController;
   import com.sulake.core.window._SafeCls_5959;
   import com.sulake.core.window._SafeCls_6024;
   import com.sulake.core.window._SafeCls_4292;
   import com.sulake.core.window.iterators.EmptyIterator;
   import com.sulake.core.window.utils.IIterator;
   import com.sulake.core.window.utils.PropertyStruct;
   import flash.geom.Rectangle;
   
   public class WidgetWindowController extends WindowController implements _SafeCls_6062
   {
      
      private var _SafeStr_8946:_SafeCls_4292;
      
      private var _SafeStr_9215:String = "";
      
      private var _SafeStr_6541:_SafeCls_6024;
      
      public function WidgetWindowController(param1:String, param2:uint, param3:uint, param4:uint, param5:WindowContext, param6:Rectangle, param7:_SafeCls_5959, param8:Function = null, param9:Array = null, param10:Array = null, param11:uint = 0)
      {
         _SafeStr_8946 = param5.getWidgetFactory();
         super(param1,param2,param3,param4,param5,param6,param7,param8,param9,param10,param11);
      }
      
      override public function dispose() : void
      {
         if(!disposed)
         {
            if(_SafeStr_6541 != null)
            {
               _SafeStr_6541.dispose();
               _SafeStr_6541 = null;
            }
            _SafeStr_8946 = null;
            super.dispose();
         }
      }
      
      override public function get properties() : Array
      {
         var _loc1_:Array = _SafeStr_6541 != null ? _SafeStr_6541.properties : [];
         _loc1_.unshift(createProperty("widget_type",_SafeStr_9215));
         return super.properties.concat(_loc1_);
      }
      
      override public function set properties(param1:Array) : void
      {
         var _loc3_:String = null;
         for each(var _loc2_ in param1)
         {
            if(_loc2_.key == "widget_type")
            {
               _loc3_ = String(_loc2_.value);
               if(_SafeStr_9215 != _loc3_)
               {
                  if(_SafeStr_6541 != null)
                  {
                     removeChildAt(0);
                     _SafeStr_6541.dispose();
                  }
                  _SafeStr_6541 = _SafeStr_8946.createWidget(String(_loc2_.value),this);
                  _SafeStr_9215 = _loc3_;
               }
               break;
            }
         }
         if(_SafeStr_6541 != null)
         {
            _SafeStr_6541.properties = param1;
         }
         super.properties = param1;
      }
      
      override public function set color(param1:uint) : void
      {
         super.color = param1;
         var _loc2_:Array = [];
         groupChildrenWithTag("_COLORIZE",_loc2_,-1);
         for each(var _loc3_ in _loc2_)
         {
            _loc3_.color = param1;
         }
      }
      
      public function get iterator() : IIterator
      {
         return _SafeStr_6541 != null ? _SafeStr_6541.iterator : EmptyIterator.INSTANCE;
      }
      
      public function get widget() : _SafeCls_6024
      {
         return _SafeStr_6541;
      }
      
      public function get rootWindow() : _SafeCls_5959
      {
         return getChildAt(0);
      }
      
      public function set rootWindow(param1:_SafeCls_5959) : void
      {
         removeChildAt(0);
         if(param1 == null)
         {
            return;
         }
         addChild(param1);
         if(param1.tags.indexOf("_EXCLUDE") < 0)
         {
            param1.tags.push("_EXCLUDE");
         }
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_4292 = "_-er"
 * @identifier _SafeCls_5959 = "_-02Z"
 * @identifier _SafeCls_6024 = "_-62O"
 * @identifier _SafeCls_6062 = "_-I1g"
 * @identifier _SafeStr_6541 = "_-c1n"
 * @identifier _SafeStr_8946 = "_-g1i"
 * @identifier _SafeStr_9215 = "_-31Y"
 */
