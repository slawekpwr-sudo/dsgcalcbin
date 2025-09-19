.class Lcom/yanhua/femv2/activity/tech/SessionListActivity$1;
.super Ljava/lang/Object;
.source "SessionListActivity.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/yanhua/femv2/activity/tech/SessionListActivity;->onCreate(Landroid/os/Bundle;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/yanhua/femv2/activity/tech/SessionListActivity;


# direct methods
.method constructor <init>(Lcom/yanhua/femv2/activity/tech/SessionListActivity;)V
    .locals 0

    .line 30
    iput-object p1, p0, Lcom/yanhua/femv2/activity/tech/SessionListActivity$1;->this$0:Lcom/yanhua/femv2/activity/tech/SessionListActivity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 0

    .line 33
    iget-object p1, p0, Lcom/yanhua/femv2/activity/tech/SessionListActivity$1;->this$0:Lcom/yanhua/femv2/activity/tech/SessionListActivity;

    invoke-virtual {p1}, Lcom/yanhua/femv2/activity/tech/SessionListActivity;->finish()V

    return-void
.end method
