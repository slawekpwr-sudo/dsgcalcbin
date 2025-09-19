.class Lio/rong/imkit/plugin/location/SearchLocationActivity$2;
.super Ljava/lang/Object;
.source "SearchLocationActivity.java"

# interfaces
.implements Landroid/view/View$OnTouchListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lio/rong/imkit/plugin/location/SearchLocationActivity;->initView()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lio/rong/imkit/plugin/location/SearchLocationActivity;


# direct methods
.method constructor <init>(Lio/rong/imkit/plugin/location/SearchLocationActivity;)V
    .locals 0

    .line 81
    iput-object p1, p0, Lio/rong/imkit/plugin/location/SearchLocationActivity$2;->this$0:Lio/rong/imkit/plugin/location/SearchLocationActivity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onTouch(Landroid/view/View;Landroid/view/MotionEvent;)Z
    .locals 3

    .line 85
    invoke-virtual {p2}, Landroid/view/MotionEvent;->getAction()I

    move-result p1

    const/4 v0, 0x1

    if-ne p1, v0, :cond_0

    .line 86
    invoke-virtual {p2}, Landroid/view/MotionEvent;->getRawX()F

    move-result p1

    iget-object p2, p0, Lio/rong/imkit/plugin/location/SearchLocationActivity$2;->this$0:Lio/rong/imkit/plugin/location/SearchLocationActivity;

    invoke-static {p2}, Lio/rong/imkit/plugin/location/SearchLocationActivity;->access$200(Lio/rong/imkit/plugin/location/SearchLocationActivity;)Landroid/widget/EditText;

    move-result-object p2

    invoke-virtual {p2}, Landroid/widget/EditText;->getRight()I

    move-result p2

    iget-object v1, p0, Lio/rong/imkit/plugin/location/SearchLocationActivity$2;->this$0:Lio/rong/imkit/plugin/location/SearchLocationActivity;

    invoke-static {v1}, Lio/rong/imkit/plugin/location/SearchLocationActivity;->access$200(Lio/rong/imkit/plugin/location/SearchLocationActivity;)Landroid/widget/EditText;

    move-result-object v1

    invoke-virtual {v1}, Landroid/widget/EditText;->getCompoundDrawables()[Landroid/graphics/drawable/Drawable;

    move-result-object v1

    const/4 v2, 0x2

    aget-object v1, v1, v2

    invoke-virtual {v1}, Landroid/graphics/drawable/Drawable;->getBounds()Landroid/graphics/Rect;

    move-result-object v1

    invoke-virtual {v1}, Landroid/graphics/Rect;->width()I

    move-result v1

    mul-int/lit8 v1, v1, 0x2

    sub-int/2addr p2, v1

    int-to-float p2, p2

    cmpl-float p1, p1, p2

    if-ltz p1, :cond_0

    .line 87
    iget-object p1, p0, Lio/rong/imkit/plugin/location/SearchLocationActivity$2;->this$0:Lio/rong/imkit/plugin/location/SearchLocationActivity;

    invoke-static {p1}, Lio/rong/imkit/plugin/location/SearchLocationActivity;->access$200(Lio/rong/imkit/plugin/location/SearchLocationActivity;)Landroid/widget/EditText;

    move-result-object p1

    const-string p2, ""

    invoke-virtual {p1, p2}, Landroid/widget/EditText;->setText(Ljava/lang/CharSequence;)V

    .line 88
    iget-object p1, p0, Lio/rong/imkit/plugin/location/SearchLocationActivity$2;->this$0:Lio/rong/imkit/plugin/location/SearchLocationActivity;

    invoke-static {p1}, Lio/rong/imkit/plugin/location/SearchLocationActivity;->access$200(Lio/rong/imkit/plugin/location/SearchLocationActivity;)Landroid/widget/EditText;

    move-result-object p1

    invoke-virtual {p1}, Landroid/widget/EditText;->clearFocus()V

    return v0

    :cond_0
    const/4 p1, 0x0

    return p1
.end method
