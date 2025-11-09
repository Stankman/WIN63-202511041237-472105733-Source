package com.sulake.habbo.catalog.viewer
{
   import com.sulake.core.window._SafeCls_5959;
   import com.sulake.core.window.components.ITextWindow;
   import com.sulake.habbo.catalog.HabboCatalog;
   import com.sulake.habbo.catalog._SafeCls_5979;
   import com.sulake.habbo.room.IRoomEngine;
   import com.sulake.habbo.room.IStuffData;
   
   public class MultiProductContainer extends SingleProductContainer
   {
      
      public function MultiProductContainer(param1:_SafeCls_5979, param2:Vector.<_SafeCls_6006>, param3:HabboCatalog)
      {
         super(param1,param2,param3);
      }
      
      override public function initProductIcon(param1:IRoomEngine, param2:IStuffData = null) : void
      {
         super.initProductIcon(param1);
         var _loc3_:_SafeCls_5959 = _SafeStr_6543.findChildByName("multiContainer");
         if(_loc3_)
         {
            _loc3_.visible = true;
         }
         var _loc4_:ITextWindow = _SafeStr_6543.findChildByName("multiCounter") as ITextWindow;
         if(_loc4_)
         {
            _loc4_.text = "x" + firstProduct.productCount;
         }
         this.setClubIconLevel(offer.clubLevel);
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_5959 = "_-02Z"
 * @identifier _SafeCls_5979 = "_-s1F"
 * @identifier _SafeCls_6006 = "_-Gs"
 * @identifier _SafeStr_6543 = "_-B2W"
 */
