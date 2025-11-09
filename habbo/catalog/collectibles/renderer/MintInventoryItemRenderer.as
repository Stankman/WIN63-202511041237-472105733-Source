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
   import com.sulake.habbo.catalog.collectibles.renderer.model.MintableItemWrapper;
   import com.sulake.habbo.catalog.collectibles.tabs.MintInventoryListTab;
   import com.sulake.habbo.communication.messages.parser.collectibles._SafeCls_1980;
   
   public class MintInventoryItemRenderer extends AbstractCollectibleItemRenderer
   {
      
      protected var _SafeStr_7123:MintInventoryListTab;
      
      public function MintInventoryItemRenderer(param1:CollectiblesController, param2:_SafeCls_1980, param3:_SafeCls_5986, param4:MintInventoryListTab, param5:int)
      {
         super(param1,new MintableItemWrapper(param2,param5),param3);
         _SafeStr_7123 = param4;
      }
      
      override protected function onClick(param1:WindowMouseEvent) : void
      {
         _SafeStr_7123.selectItem(this);
      }
      
      override public function updateVisuals() : void
      {
         amountText.caption = isComplete ? "x" + renderableItem.amount : "-";
         amountTextBorder.color = isComplete ? 3374080 : 7441834;
      }
      
      public function get item() : _SafeCls_1980
      {
         return (renderableItem as MintableItemWrapper).productItem;
      }
      
      override protected function completeColoring() : Object
      {
         return incompleteColoring();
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
 * @identifier _SafeCls_1980 = "_-D1a"
 * @identifier _SafeCls_5986 = "_-Ru"
 * @identifier _SafeCls_6057 = "_-P1v"
 * @identifier _SafeCls_6062 = "_-I1g"
 * @identifier _SafeCls_6139 = "_-b1g"
 * @identifier _SafeStr_7123 = "_-F5"
 */
