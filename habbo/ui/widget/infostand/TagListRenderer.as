package com.sulake.habbo.ui.widget.infostand
{
   import com.sulake.core.assets.XmlAsset;
   import com.sulake.core.window._SafeCls_5959;
   import com.sulake.core.window._SafeCls_5986;
   import com.sulake.core.window.components.ITextWindow;
   import flash.geom.Rectangle;
   
   public class TagListRenderer
   {
      
      private const MARGIN_X:int = 5;
      
      private const MARGIN_Y:int = 5;
      
      private var _SafeStr_6541:InfoStandWidget;
      
      private var _SafeStr_2200:Function;
      
      private var _offsetX:int;
      
      private var _offsetY:int;
      
      private var _SafeStr_8468:Rectangle = null;
      
      private var _SafeStr_10097:int = 0;
      
      private var _SafeStr_8863:Array;
      
      public function TagListRenderer(param1:InfoStandWidget, param2:Function)
      {
         super();
         _SafeStr_6541 = param1;
         _SafeStr_2200 = param2;
      }
      
      public function dispose() : void
      {
         _SafeStr_6541 = null;
         _SafeStr_2200 = null;
      }
      
      public function renderTags(param1:Array, param2:_SafeCls_5986, param3:Array) : int
      {
         _SafeStr_8863 = param3;
         if(_SafeStr_8863 != null)
         {
            var _loc4_:Array = [];
            while(true)
            {
               var _loc5_:String = param1.pop();
               if(_loc5_ == null)
               {
                  break;
               }
               param3.indexOf(null) != -1 ? null.unshift(null) : uint(null.push(null));
            }
            param1 = null;
         }
         while(param2.removeChildAt(0) != null)
         {
         }
         _SafeStr_10097 = 0;
         _offsetX = 0;
         _offsetY = 0;
         _SafeStr_8468 = param2.rectangle;
         _SafeStr_8468.height = 150;
         var _loc7_:int = 0;
         while(0 < param1.length)
         {
            var _loc9_:ITextWindow = createTag(param1[0] as String);
            if(fit(null))
            {
               param2.addChild(null);
            }
            else
            {
               null.dispose();
            }
            _loc7_++;
         }
         var _loc8_:int = param2.numChildren;
         if(_loc8_ == 0)
         {
            return 0;
         }
         var _loc6_:_SafeCls_5959 = param2.getChildAt(param2.numChildren - 1);
         return _loc6_.bottom;
      }
      
      private function fit(param1:_SafeCls_5959) : Boolean
      {
         if(param1.width > _SafeStr_8468.width)
         {
            return false;
         }
         if(_offsetY + param1.height > _SafeStr_8468.height)
         {
            return false;
         }
         if(_offsetX + param1.width > _SafeStr_8468.width)
         {
            _offsetX = 0;
            _offsetY += param1.height + 5;
            return fit(param1);
         }
         param1.offset(_offsetX,_offsetY);
         _offsetX += param1.width + 5;
         return true;
      }
      
      private function createTag(param1:String) : ITextWindow
      {
         var _loc2_:XmlAsset = null;
         if(_SafeStr_8863 != null && _SafeStr_8863.indexOf(param1) != -1)
         {
            _loc2_ = _SafeStr_6541.assets.getAssetByName("user_tag_highlighted") as XmlAsset;
         }
         else
         {
            _loc2_ = _SafeStr_6541.assets.getAssetByName("user_tag") as XmlAsset;
         }
         if(_loc2_ == null)
         {
            return null;
         }
         var _loc3_:ITextWindow = _SafeStr_6541.windowManager.buildFromXML(_loc2_.content as XML) as ITextWindow;
         if(_loc3_ == null)
         {
            throw new Error("Failed to construct window from XML!");
         }
         _loc3_.addEventListener("WME_CLICK",_SafeStr_2200);
         _loc3_.caption = param1;
         return _loc3_;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_5959 = "_-02Z"
 * @identifier _SafeCls_5986 = "_-Ru"
 * @identifier _SafeStr_2200 = "_-E2O"
 * @identifier _SafeStr_6541 = "_-c1n"
 * @identifier _SafeStr_8468 = "_-K1n"
 * @identifier _SafeStr_8863 = "_-82J"
 * @identifier _SafeStr_10097 = "_-31a"
 */
