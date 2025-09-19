.class Lio/rong/imkit/activity/CSLeaveMessageActivity$3;
.super Ljava/lang/Object;
.source "CSLeaveMessageActivity.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lio/rong/imkit/activity/CSLeaveMessageActivity;->onEventMainThread(Lio/rong/imkit/model/Event$CSTerminateEvent;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lio/rong/imkit/activity/CSLeaveMessageActivity;

.field final synthetic val$alertDialog:Landroid/app/AlertDialog;

.field final synthetic val$event:Lio/rong/imkit/model/Event$CSTerminateEvent;


# direct methods
.method constructor <init>(Lio/rong/imkit/activity/CSLeaveMessageActivity;Landroid/app/AlertDialog;Lio/rong/imkit/model/Event$CSTerminateEvent;)V
    .locals 0

    .line 250
    iput-object p1, p0, Lio/rong/imkit/activity/CSLeaveMessageActivity$3;->this$0:Lio/rong/imkit/activity/CSLeaveMessageActivity;

    iput-object p2, p0, Lio/rong/imkit/activity/CSLeaveMessageActivity$3;->val$alertDialog:Landroid/app/AlertDialog;

    iput-object p3, p0, Lio/rong/imkit/activity/CSLeaveMessageActivity$3;->val$event:Lio/rong/imkit/model/Event$CSTerminateEvent;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 0

    .line 253
    iget-object p1, p0, Lio/rong/imkit/activity/CSLeaveMessageActivity$3;->val$alertDialog:Landroid/app/AlertDialog;

    invoke-virtual {p1}, Landroid/app/AlertDialog;->dismiss()V

    .line 254
    iget-object p1, p0, Lio/rong/imkit/activity/CSLeaveMessageActivity$3;->this$0:Lio/rong/imkit/activity/CSLeaveMessageActivity;

    invoke-static {p1}, Lio/rong/imkit/activity/CSLeaveMessageActivity;->access$200(Lio/rong/imkit/activity/CSLeaveMessageActivity;)V

    .line 255
    iget-object p1, p0, Lio/rong/imkit/activity/CSLeaveMessageActivity$3;->val$event:Lio/rong/imkit/model/Event$CSTerminateEvent;

    invoke-virtual {p1}, Lio/rong/imkit/model/Event$CSTerminateEvent;->getActivity()Landroid/app/Activity;

    move-result-object p1

    invoke-virtual {p1}, Landroid/app/Activity;->finish()V

    .line 256
    iget-object p1, p0, Lio/rong/imkit/activity/CSLeaveMessageActivity$3;->this$0:Lio/rong/imkit/activity/CSLeaveMessageActivity;

    invoke-virtual {p1}, Lio/rong/imkit/activity/CSLeaveMessageActivity;->finish()V

    return-void
.end method
