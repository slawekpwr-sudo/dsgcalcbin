.class Lio/rong/imkit/plugin/location/SearchLocationActivity$4;
.super Ljava/lang/Object;
.source "SearchLocationActivity.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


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

    .line 108
    iput-object p1, p0, Lio/rong/imkit/plugin/location/SearchLocationActivity$4;->this$0:Lio/rong/imkit/plugin/location/SearchLocationActivity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 0

    .line 111
    iget-object p1, p0, Lio/rong/imkit/plugin/location/SearchLocationActivity$4;->this$0:Lio/rong/imkit/plugin/location/SearchLocationActivity;

    invoke-virtual {p1}, Lio/rong/imkit/plugin/location/SearchLocationActivity;->finish()V

    return-void
.end method
