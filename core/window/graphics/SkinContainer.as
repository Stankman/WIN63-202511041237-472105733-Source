package com.sulake.core.window.graphics
{
   import com.sulake.core.window.graphics.renderer.*;
   import com.sulake.core.window.utils.DefaultAttStruct;
   import flash.utils.Dictionary;
   
   public class SkinContainer implements ISkinContainer
   {
      
      private static const MAX_STYLE_COUNT:uint = 100;
      
      protected static var statesByRenderPriority:Array;
      
      private var _disposed:Boolean = false;
      
      private var _SafeStr_7534:Dictionary;
      
      private var _SafeStr_7763:Dictionary;
      
      private var _SafeStr_7887:Dictionary;
      
      private var _SafeStr_7766:Dictionary;
      
      public function SkinContainer()
      {
         super();
         _SafeStr_7534 = new Dictionary();
         _SafeStr_7763 = new Dictionary();
         _SafeStr_7887 = new Dictionary();
         _SafeStr_7766 = new Dictionary();
         if(statesByRenderPriority == null)
         {
            statesByRenderPriority = [];
            statesByRenderPriority.push(64);
            statesByRenderPriority.push(32);
            statesByRenderPriority.push(16);
            statesByRenderPriority.push(8);
            statesByRenderPriority.push(4);
            statesByRenderPriority.push(2);
            statesByRenderPriority.push(1);
            statesByRenderPriority.push(0);
         }
      }
      
      public function get disposed() : Boolean
      {
         return _disposed;
      }
      
      public function dispose() : void
      {
         _SafeStr_7534 = null;
         _SafeStr_7763 = null;
         _SafeStr_7887 = null;
         _SafeStr_7766 = null;
         _disposed = true;
      }
      
      public function addSkinRenderer(param1:uint, param2:uint, param3:String, param4:ISkinRenderer, param5:XML, param6:DefaultAttStruct) : void
      {
         if(_SafeStr_7534[param1] == null)
         {
            _SafeStr_7534[param1] = new Array(100);
         }
         _SafeStr_7534[param1][param2] = param4;
         if(_SafeStr_7763[param1] == null)
         {
            _SafeStr_7763[param1] = new Array(100);
         }
         _SafeStr_7763[param1][param2] = param6;
         if(_SafeStr_7887[param1] == null)
         {
            _SafeStr_7887[param1] = new Array(100);
         }
         _SafeStr_7887[param1][param2] = param5;
         if(_SafeStr_7766[param1] == null)
         {
            _SafeStr_7766[param1] = new Array(100);
         }
         _SafeStr_7766[param1][param2] = param3 != null && param3.length > 0 ? param3 : param2.toString();
      }
      
      public function getSkinRendererByTypeAndStyle(param1:uint, param2:uint) : ISkinRenderer
      {
         var _loc4_:Array = _SafeStr_7534[param1];
         if(_loc4_)
         {
            var _loc3_:ISkinRenderer = _loc4_[param2];
            if(param2 != 0)
            {
               _loc3_ = _loc4_[0];
            }
         }
         return null;
      }
      
      public function skinRendererExists(param1:uint, param2:uint) : Boolean
      {
         return _SafeStr_7534[param1] && _SafeStr_7534[param1][param2];
      }
      
      public function getDefaultAttributesByTypeAndStyle(param1:uint, param2:uint) : DefaultAttStruct
      {
         var _loc4_:Array = _SafeStr_7763[param1];
         if(_loc4_)
         {
            var _loc3_:DefaultAttStruct = _loc4_[param2];
            if(param2 != 0)
            {
               _loc3_ = _loc4_[0];
            }
         }
         return null;
      }
      
      public function getWindowLayoutByTypeAndStyle(param1:uint, param2:uint) : XML
      {
         var _loc3_:Array = _SafeStr_7887[param1];
         if(_loc3_ == null)
         {
            return null;
         }
         if(_loc3_[param2] == null)
         {
            return _loc3_[0];
         }
         return _loc3_[param2];
      }
      
      public function getIntentByTypeAndStyle(param1:uint, param2:uint) : String
      {
         var _loc3_:Array = _SafeStr_7766[param1];
         return _loc3_ != null && _loc3_[param2] != null ? _loc3_[param2] : null;
      }
      
      public function getTheActualState(param1:uint, param2:uint, param3:uint) : uint
      {
         var _loc5_:int = 0;
         var _loc4_:ISkinRenderer = getSkinRendererByTypeAndStyle(param1,param2);
         if(_loc4_)
         {
            for each(_loc5_ in statesByRenderPriority)
            {
               if((param3 & _loc5_) == _loc5_)
               {
                  if(_loc4_.isStateDrawable(_loc5_))
                  {
                     return _loc5_;
                  }
               }
            }
         }
         return 0;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeStr_7534 = "_-H2g"
 * @identifier _SafeStr_7763 = "_-R3"
 * @identifier _SafeStr_7766 = "_-bK"
 * @identifier _SafeStr_7887 = "_-51x"
 */
