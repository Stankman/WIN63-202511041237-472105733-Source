package com.sulake.habbo.catalog.collectibles.renderer
{
   import com.sulake.core.window._SafeCls_5986;
   import com.sulake.core.window.components.IStaticBitmapWrapperWindow;
   import com.sulake.core.window.components.ITextWindow;
   import com.sulake.core.window.components._SafeCls_6062;
   import com.sulake.core.window.components._SafeCls_6057;
   import com.sulake.core.window.components._SafeCls_6139;
   import com.sulake.core.window.events.WindowMouseEvent;
   import com.sulake.habbo.catalog.collectibles.CollectiblesController;
   import com.sulake.habbo.catalog.collectibles.renderer.model.BaseItemWrapper;
   import com.sulake.habbo.catalog.collectibles.tabs.ShopTab;
   import com.sulake.habbo.communication.messages.parser.collectibles._SafeCls_2088;
   import com.sulake.habbo.communication.messages.parser.collectibles._SafeCls_2006;
   
   public class ShopCollectibleItemRenderer extends AbstractCollectibleItemRenderer
   {
      
      protected var _SafeStr_9924:ShopTab;
      
      protected var _offer:_SafeCls_2088;
      
      public function ShopCollectibleItemRenderer(param1:CollectiblesController, param2:_SafeCls_2088, param3:_SafeCls_5986, param4:ShopTab)
      {
         _SafeStr_9924 = param4;
         _offer = param2;
         super(param1,new BaseItemWrapper(param2.productInfo),param3);
      }
      
      override protected function onClick(param1:WindowMouseEvent) : void
      {
         _SafeStr_9924.selectItem(this);
      }
      
      override public function updateVisuals() : void
      {
         amountText.caption = _offer.emeraldPrice.toString();
      }
      
      public function get item() : _SafeCls_2006
      {
         return (renderableItem as BaseItemWrapper).baseItem;
      }
      
      public function get offer() : _SafeCls_2088
      {
         return _offer;
      }
      
      override protected function get borderOutline() : _SafeCls_6057
      {
         return container.findChildByName("border_outline") as _SafeCls_6057;
      }
      
      override protected function get borderBackground() : _SafeCls_6057
      {
         return container.findChildByName("border_background") as _SafeCls_6057;
      }
      
      override protected function get amountText() : ITextWindow
      {
         return container.findChildByName("number") as ITextWindow;
      }
      
      override protected function get amountTextBorder() : _SafeCls_6057
      {
         return container.findChildByName("text_border") as _SafeCls_6057;
      }
      
      private function get checkmarkIcon() : IStaticBitmapWrapperWindow
      {
         return container.findChildByName("checkmark_icon") as IStaticBitmapWrapperWindow;
      }
      
      override protected function get bitmapWindow() : _SafeCls_6139
      {
         return container.findChildByTag("BITMAP") as _SafeCls_6139;
      }
      
      override protected function get unknownImageWindow() : IStaticBitmapWrapperWindow
      {
         return container.findChildByName("unknown_image") as IStaticBitmapWrapperWindow;
      }
      
      override protected function get badgeImageWindow() : _SafeCls_6062
      {
         return container.findChildByName("badge_image_widget") as _SafeCls_6062;
      }
      
      override protected function get petImageWindow() : _SafeCls_6062
      {
         return container.findChildByName("pet_image_widget") as _SafeCls_6062;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_2006 = "_-Vx"
 * @identifier _SafeCls_2088 = "_-N1t"
 * @identifier _SafeCls_5986 = "_-Ru"
 * @identifier _SafeCls_6057 = "_-P1v"
 * @identifier _SafeCls_6062 = "_-I1g"
 * @identifier _SafeCls_6139 = "_-b1g"
 * @identifier _SafeStr_9924 = "_-9m"
 */
