class mx.transitions.Iris extends mx.transitions.Transition
{
   var _content;
   var _cornerMode;
   var _height;
   var _innerBounds;
   var _mask;
   var _maxDimension;
   var _minDimension;
   var _width;
   var direction;
   var drawBox;
   var drawCircle;
   var getNextHighestDepthMC;
   static var version = "1.1.0.52";
   static var SQUARE = "SQUARE";
   static var CIRCLE = "CIRCLE";
   var type = mx.transitions.Iris;
   var className = "Iris";
   var _startPoint = 5;
   var _shape = "SQUARE";
   function Iris(content, transParams, manager)
   {
      super();
      this.init(content,transParams,manager);
   }
   function init(content, transParams, manager)
   {
      super.init(content,transParams,manager);
      if(transParams.startPoint)
      {
         this._startPoint = transParams.startPoint;
      }
      if(transParams.shape != undefined)
      {
         this._shape = transParams.shape;
      }
      this._maxDimension = Math.max(this._width,this._height);
      this._minDimension = Math.min(this._width,this._height);
      if(this._startPoint % 2)
      {
         this._cornerMode = true;
      }
      if(this._shape == "SQUARE")
      {
         if(this._cornerMode)
         {
            this._render = this._renderSquareCorner;
         }
         else
         {
            this._render = this._renderSquareEdge;
         }
      }
      else if(this._shape == "CIRCLE")
      {
         this._render = this._renderCircle;
      }
      this._initMask();
   }
   function start()
   {
      this._content.setMask(this._mask);
      super.start();
   }
   function cleanUp()
   {
      this._mask.removeMovieClip();
      super.cleanUp();
   }
   function _initMask()
   {
      var _loc4_ = this._content;
      var _loc5_ = this.getNextHighestDepthMC(_loc4_);
      var _loc0_;
      var _loc2_ = this._mask = _loc4_.createEmptyMovieClip("__mask_Iris_" + this.direction,_loc5_);
      _loc2_._visible = false;
      var _loc3_ = this._innerBounds;
      switch(this._startPoint)
      {
         case 1:
            _loc2_._x = _loc3_.xMin;
            _loc2_._y = _loc3_.yMin;
            return;
         case 4:
            _loc2_._x = _loc3_.xMin;
            _loc2_._y = (_loc3_.yMin + _loc3_.yMax) * 0.5;
            return;
         case 3:
            _loc2_._rotation = 90;
            _loc2_._x = _loc3_.xMax;
            _loc2_._y = _loc3_.yMin;
            return;
         case 2:
            _loc2_._rotation = 90;
            _loc2_._x = (_loc3_.xMin + _loc3_.xMax) * 0.5;
            _loc2_._y = _loc3_.yMin;
            return;
         case 9:
            _loc2_._rotation = 180;
            _loc2_._x = _loc3_.xMax;
            _loc2_._y = _loc3_.yMax;
            return;
         case 6:
            _loc2_._rotation = 180;
            _loc2_._x = _loc3_.xMax;
            _loc2_._y = (_loc3_.yMin + _loc3_.yMax) * 0.5;
            return;
         case 7:
            _loc2_._rotation = -90;
            _loc2_._x = _loc3_.xMin;
            _loc2_._y = _loc3_.yMax;
            return;
         case 8:
            _loc2_._rotation = -90;
            _loc2_._x = (_loc3_.xMin + _loc3_.xMax) * 0.5;
            _loc2_._y = _loc3_.yMax;
            return;
         case 5:
            _loc2_._x = (_loc3_.xMin + _loc3_.xMax) * 0.5;
            _loc2_._y = (_loc3_.yMin + _loc3_.yMax) * 0.5;
            return;
         default:
            return;
      }
   }
   function _render(p)
   {
   }
   function _renderCircle(p)
   {
      var _loc2_ = this._mask;
      _loc2_.clear();
      _loc2_.beginFill(16711680);
      var _loc4_;
      if(this._startPoint == 5)
      {
         _loc4_ = 0.5 * Math.sqrt(this._width * this._width + this._height * this._height);
         this.drawCircle(_loc2_,0,0,p * _loc4_);
      }
      else if(this._cornerMode)
      {
         _loc4_ = Math.sqrt(this._width * this._width + this._height * this._height);
         this._drawQuarterCircle(_loc2_,p * _loc4_);
      }
      else
      {
         if(this._startPoint == 4 || this._startPoint == 6)
         {
            _loc4_ = Math.sqrt(this._width * this._width + 0.25 * this._height * this._height);
         }
         else if(this._startPoint == 2 || this._startPoint == 8)
         {
            _loc4_ = Math.sqrt(0.25 * this._width * this._width + this._height * this._height);
         }
         this._drawHalfCircle(_loc2_,p * _loc4_);
      }
      _loc2_.endFill();
   }
   function _drawQuarterCircle(mc, r)
   {
      var _loc3_ = 0;
      var _loc2_ = 0;
      mc.lineTo(r,0);
      mc.curveTo(r + _loc3_,0.41421356237309503 * r + _loc2_,0.7071067811865475 * r + _loc3_,0.7071067811865475 * r + _loc2_);
      mc.curveTo(0.41421356237309503 * r + _loc3_,r + _loc2_,_loc3_,r + _loc2_);
   }
   function _drawHalfCircle(mc, r)
   {
      var _loc3_ = 0;
      var _loc2_ = 0;
      mc.lineTo(0,- r);
      mc.curveTo(0.41421356237309503 * r + _loc3_,- r + _loc2_,0.7071067811865475 * r + _loc3_,-0.7071067811865475 * r + _loc2_);
      mc.curveTo(r + _loc3_,-0.41421356237309503 * r + _loc2_,r + _loc3_,_loc2_);
      mc.curveTo(r + _loc3_,0.41421356237309503 * r + _loc2_,0.7071067811865475 * r + _loc3_,0.7071067811865475 * r + _loc2_);
      mc.curveTo(0.41421356237309503 * r + _loc3_,r + _loc2_,_loc3_,r + _loc2_);
      mc.lineTo(0,0);
   }
   function _renderSquareEdge(p)
   {
      var _loc2_ = this._mask;
      _loc2_.clear();
      _loc2_.beginFill(16711680);
      var _loc5_ = this._startPoint;
      var _loc6_ = p * this._width;
      var _loc4_ = p * this._height;
      var _loc3_ = p * this._maxDimension;
      if(_loc5_ == 4 || _loc5_ == 6)
      {
         this.drawBox(_loc2_,0,-0.5 * _loc4_,_loc6_,_loc4_);
      }
      else if(this._height < this._width)
      {
         this.drawBox(_loc2_,0,-0.5 * _loc3_,_loc4_,_loc6_);
      }
      else
      {
         this.drawBox(_loc2_,0,-0.5 * _loc3_,_loc3_,_loc3_);
      }
      _loc2_.endFill();
   }
   function _renderSquareCorner(p)
   {
      var _loc2_ = this._mask;
      _loc2_.clear();
      _loc2_.beginFill(16711680);
      var _loc5_ = this._startPoint;
      var _loc4_ = p * this._width;
      var _loc3_ = p * this._height;
      if(_loc5_ == 5)
      {
         this.drawBox(_loc2_,-0.5 * _loc4_,-0.5 * _loc3_,_loc4_,_loc3_);
      }
      else if(_loc5_ == 3 || _loc5_ == 7)
      {
         this.drawBox(_loc2_,0,0,_loc3_,_loc4_);
      }
      else
      {
         this.drawBox(_loc2_,0,0,_loc4_,_loc3_);
      }
      _loc2_.endFill();
   }
}
