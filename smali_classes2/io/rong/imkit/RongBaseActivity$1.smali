.class Lio/rong/imkit/RongBaseActivity$1;
.super Ljava/lang/Object;
.source "RongBaseActivity.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lio/rong/imkit/RongBaseActivity;->onCreate(Landroid/os/Bundle;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lio/rong/imkit/RongBaseActivity;


# direct methods
.method constructor <init>(Lio/rong/imkit/RongBaseActivity;)V
    .locals 0

    .line 35
    iput-object p1, p0, Lio/rong/imkit/RongBaseActivity$1;->this$0:Lio/rong/imkit/RongBaseActivity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 0

    .line 38
    iget-object p1, p0, Lio/rong/imkit/RongBaseActivity$1;->this$0:Lio/rong/imkit/RongBaseActivity;

    invoke-virtual {p1}, Lio/rong/imkit/RongBaseActivity;->finish()V

    return-void
.end method
