.class Lcom/yanhua/femv2/activity/FlowControl$1$1$1;
.super Ljava/lang/Object;
.source "FlowControl.java"

# interfaces
.implements Lcom/yanhua/femv2/ui/dlg/CheckBoxDialog$OnNegativeClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/yanhua/femv2/activity/FlowControl$1$1;->run()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$2:Lcom/yanhua/femv2/activity/FlowControl$1$1;


# direct methods
.method constructor <init>(Lcom/yanhua/femv2/activity/FlowControl$1$1;)V
    .locals 0

    .line 180
    iput-object p1, p0, Lcom/yanhua/femv2/activity/FlowControl$1$1$1;->this$2:Lcom/yanhua/femv2/activity/FlowControl$1$1;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public cancel(Lcom/yanhua/femv2/ui/dlg/CheckBoxDialog;)V
    .locals 4

    .line 183
    invoke-static {}, Lcom/yanhua/femv2/activity/FlowControl;->access$000()Lcom/yanhua/femv2/utils/SharedDataManager$SharedData;

    move-result-object v0

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v1

    const-string v3, "background_run_prompt_time"

    invoke-virtual {v0, v3, v1, v2}, Lcom/yanhua/femv2/utils/SharedDataManager$SharedData;->put(Ljava/lang/String;J)V

    .line 184
    invoke-virtual {p1}, Lcom/yanhua/femv2/ui/dlg/CheckBoxDialog;->dismiss()V

    return-void
.end method
