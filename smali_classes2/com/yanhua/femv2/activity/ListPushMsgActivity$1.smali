.class Lcom/yanhua/femv2/activity/ListPushMsgActivity$1;
.super Ljava/lang/Object;
.source "ListPushMsgActivity.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/yanhua/femv2/activity/ListPushMsgActivity;->onCreate(Landroid/os/Bundle;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/yanhua/femv2/activity/ListPushMsgActivity;


# direct methods
.method constructor <init>(Lcom/yanhua/femv2/activity/ListPushMsgActivity;)V
    .locals 0

    .line 38
    iput-object p1, p0, Lcom/yanhua/femv2/activity/ListPushMsgActivity$1;->this$0:Lcom/yanhua/femv2/activity/ListPushMsgActivity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 0

    .line 41
    iget-object p1, p0, Lcom/yanhua/femv2/activity/ListPushMsgActivity$1;->this$0:Lcom/yanhua/femv2/activity/ListPushMsgActivity;

    invoke-virtual {p1}, Lcom/yanhua/femv2/activity/ListPushMsgActivity;->finish()V

    return-void
.end method
