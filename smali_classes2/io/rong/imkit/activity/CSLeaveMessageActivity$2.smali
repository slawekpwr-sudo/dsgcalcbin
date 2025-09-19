.class Lio/rong/imkit/activity/CSLeaveMessageActivity$2;
.super Ljava/lang/Object;
.source "CSLeaveMessageActivity.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lio/rong/imkit/activity/CSLeaveMessageActivity;->onCreate(Landroid/os/Bundle;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lio/rong/imkit/activity/CSLeaveMessageActivity;


# direct methods
.method constructor <init>(Lio/rong/imkit/activity/CSLeaveMessageActivity;)V
    .locals 0

    .line 91
    iput-object p1, p0, Lio/rong/imkit/activity/CSLeaveMessageActivity$2;->this$0:Lio/rong/imkit/activity/CSLeaveMessageActivity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 0

    .line 94
    iget-object p1, p0, Lio/rong/imkit/activity/CSLeaveMessageActivity$2;->this$0:Lio/rong/imkit/activity/CSLeaveMessageActivity;

    invoke-static {p1}, Lio/rong/imkit/activity/CSLeaveMessageActivity;->access$200(Lio/rong/imkit/activity/CSLeaveMessageActivity;)V

    .line 95
    iget-object p1, p0, Lio/rong/imkit/activity/CSLeaveMessageActivity$2;->this$0:Lio/rong/imkit/activity/CSLeaveMessageActivity;

    invoke-virtual {p1}, Lio/rong/imkit/activity/CSLeaveMessageActivity;->finish()V

    return-void
.end method
