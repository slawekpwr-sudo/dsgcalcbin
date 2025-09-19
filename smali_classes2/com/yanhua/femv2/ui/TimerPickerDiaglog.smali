.class public Lcom/yanhua/femv2/ui/TimerPickerDiaglog;
.super Landroid/app/Dialog;
.source "TimerPickerDiaglog.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/yanhua/femv2/ui/TimerPickerDiaglog$CallBack;
    }
.end annotation


# instance fields
.field private cancel_tv:Landroid/widget/Button;

.field private mContext:Landroid/content/Context;

.field private mcall:Lcom/yanhua/femv2/ui/TimerPickerDiaglog$CallBack;

.field private over_h:Lcom/yanhua/femv2/ui/wheelview/LoopView;

.field private over_m:Lcom/yanhua/femv2/ui/wheelview/LoopView;

.field private start_h:Lcom/yanhua/femv2/ui/wheelview/LoopView;

.field private start_m:Lcom/yanhua/femv2/ui/wheelview/LoopView;

.field private submit_tv:Landroid/widget/Button;


# direct methods
.method public constructor <init>(Landroid/content/Context;I)V
    .locals 5

    .line 32
    invoke-direct {p0, p1, p2}, Landroid/app/Dialog;-><init>(Landroid/content/Context;I)V

    .line 33
    iput-object p1, p0, Lcom/yanhua/femv2/ui/TimerPickerDiaglog;->mContext:Landroid/content/Context;

    const p1, 0x7f0c009e

    .line 34
    invoke-virtual {p0, p1}, Lcom/yanhua/femv2/ui/TimerPickerDiaglog;->setContentView(I)V

    const p1, 0x7f090470

    .line 35
    invoke-virtual {p0, p1}, Lcom/yanhua/femv2/ui/TimerPickerDiaglog;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/Button;

    iput-object p1, p0, Lcom/yanhua/femv2/ui/TimerPickerDiaglog;->submit_tv:Landroid/widget/Button;

    .line 36
    iget-object p1, p0, Lcom/yanhua/femv2/ui/TimerPickerDiaglog;->submit_tv:Landroid/widget/Button;

    invoke-virtual {p1, p0}, Landroid/widget/Button;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    const p1, 0x7f0900ae

    .line 37
    invoke-virtual {p0, p1}, Lcom/yanhua/femv2/ui/TimerPickerDiaglog;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/Button;

    iput-object p1, p0, Lcom/yanhua/femv2/ui/TimerPickerDiaglog;->cancel_tv:Landroid/widget/Button;

    .line 38
    iget-object p1, p0, Lcom/yanhua/femv2/ui/TimerPickerDiaglog;->cancel_tv:Landroid/widget/Button;

    invoke-virtual {p1, p0}, Landroid/widget/Button;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    const p1, 0x7f090463

    .line 39
    invoke-virtual {p0, p1}, Lcom/yanhua/femv2/ui/TimerPickerDiaglog;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Lcom/yanhua/femv2/ui/wheelview/LoopView;

    iput-object p1, p0, Lcom/yanhua/femv2/ui/TimerPickerDiaglog;->start_h:Lcom/yanhua/femv2/ui/wheelview/LoopView;

    const p1, 0x7f090464

    .line 40
    invoke-virtual {p0, p1}, Lcom/yanhua/femv2/ui/TimerPickerDiaglog;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Lcom/yanhua/femv2/ui/wheelview/LoopView;

    iput-object p1, p0, Lcom/yanhua/femv2/ui/TimerPickerDiaglog;->start_m:Lcom/yanhua/femv2/ui/wheelview/LoopView;

    const p1, 0x7f0902a0

    .line 41
    invoke-virtual {p0, p1}, Lcom/yanhua/femv2/ui/TimerPickerDiaglog;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Lcom/yanhua/femv2/ui/wheelview/LoopView;

    iput-object p1, p0, Lcom/yanhua/femv2/ui/TimerPickerDiaglog;->over_h:Lcom/yanhua/femv2/ui/wheelview/LoopView;

    const p1, 0x7f0902a1

    .line 42
    invoke-virtual {p0, p1}, Lcom/yanhua/femv2/ui/TimerPickerDiaglog;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Lcom/yanhua/femv2/ui/wheelview/LoopView;

    iput-object p1, p0, Lcom/yanhua/femv2/ui/TimerPickerDiaglog;->over_m:Lcom/yanhua/femv2/ui/wheelview/LoopView;

    .line 43
    new-instance p1, Ljava/util/ArrayList;

    invoke-direct {p1}, Ljava/util/ArrayList;-><init>()V

    .line 44
    new-instance p2, Ljava/util/ArrayList;

    invoke-direct {p2}, Ljava/util/ArrayList;-><init>()V

    const/4 v0, 0x0

    const/4 v1, 0x0

    :goto_0
    const/16 v2, 0x18

    const-string v3, "0"

    const/16 v4, 0xa

    if-ge v1, v2, :cond_1

    .line 47
    invoke-static {v1}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v2

    if-ge v1, v4, :cond_0

    .line 49
    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v4, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    .line 51
    :cond_0
    invoke-interface {p1, v2}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    :cond_1
    :goto_1
    const/16 v1, 0x3c

    if-ge v0, v1, :cond_3

    .line 54
    invoke-static {v0}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v1

    if-ge v0, v4, :cond_2

    .line 56
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    .line 58
    :cond_2
    invoke-interface {p2, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    add-int/lit8 v0, v0, 0x1

    goto :goto_1

    .line 60
    :cond_3
    iget-object v0, p0, Lcom/yanhua/femv2/ui/TimerPickerDiaglog;->start_h:Lcom/yanhua/femv2/ui/wheelview/LoopView;

    invoke-virtual {v0, p1}, Lcom/yanhua/femv2/ui/wheelview/LoopView;->setItems(Ljava/util/List;)V

    .line 61
    iget-object v0, p0, Lcom/yanhua/femv2/ui/TimerPickerDiaglog;->start_h:Lcom/yanhua/femv2/ui/wheelview/LoopView;

    const/high16 v1, 0x41a00000    # 20.0f

    invoke-virtual {v0, v1}, Lcom/yanhua/femv2/ui/wheelview/LoopView;->setTextSize(F)V

    .line 62
    iget-object v0, p0, Lcom/yanhua/femv2/ui/TimerPickerDiaglog;->start_m:Lcom/yanhua/femv2/ui/wheelview/LoopView;

    invoke-virtual {v0, p2}, Lcom/yanhua/femv2/ui/wheelview/LoopView;->setItems(Ljava/util/List;)V

    .line 63
    iget-object v0, p0, Lcom/yanhua/femv2/ui/TimerPickerDiaglog;->start_m:Lcom/yanhua/femv2/ui/wheelview/LoopView;

    invoke-virtual {v0, v1}, Lcom/yanhua/femv2/ui/wheelview/LoopView;->setTextSize(F)V

    .line 64
    iget-object v0, p0, Lcom/yanhua/femv2/ui/TimerPickerDiaglog;->over_h:Lcom/yanhua/femv2/ui/wheelview/LoopView;

    invoke-virtual {v0, p1}, Lcom/yanhua/femv2/ui/wheelview/LoopView;->setItems(Ljava/util/List;)V

    .line 65
    iget-object p1, p0, Lcom/yanhua/femv2/ui/TimerPickerDiaglog;->over_h:Lcom/yanhua/femv2/ui/wheelview/LoopView;

    invoke-virtual {p1, v1}, Lcom/yanhua/femv2/ui/wheelview/LoopView;->setTextSize(F)V

    .line 66
    iget-object p1, p0, Lcom/yanhua/femv2/ui/TimerPickerDiaglog;->over_m:Lcom/yanhua/femv2/ui/wheelview/LoopView;

    invoke-virtual {p1, p2}, Lcom/yanhua/femv2/ui/wheelview/LoopView;->setItems(Ljava/util/List;)V

    .line 67
    iget-object p1, p0, Lcom/yanhua/femv2/ui/TimerPickerDiaglog;->over_m:Lcom/yanhua/femv2/ui/wheelview/LoopView;

    invoke-virtual {p1, v1}, Lcom/yanhua/femv2/ui/wheelview/LoopView;->setTextSize(F)V

    return-void
.end method

.method private check(Lcom/yanhua/femv2/net/message/YHMessage;)Z
    .locals 4

    const/4 v0, 0x0

    .line 131
    invoke-virtual {p1, v0}, Lcom/yanhua/femv2/net/message/YHMessage;->get(I)B

    move-result v1

    const/4 v2, 0x1

    .line 132
    invoke-virtual {p1, v2}, Lcom/yanhua/femv2/net/message/YHMessage;->getStr(I)Ljava/lang/String;

    .line 133
    iget p1, p1, Lcom/yanhua/femv2/net/message/YHMessage;->cmd:I

    const v3, 0xa4000c

    if-ne p1, v3, :cond_0

    if-nez v1, :cond_0

    return v2

    :cond_0
    return v0
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 3

    .line 90
    invoke-virtual {p1}, Landroid/view/View;->getId()I

    move-result p1

    const v0, 0x7f0900ae

    if-eq p1, v0, :cond_3

    const v0, 0x7f090470

    if-eq p1, v0, :cond_0

    goto :goto_1

    .line 92
    :cond_0
    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v0, p0, Lcom/yanhua/femv2/ui/TimerPickerDiaglog;->start_h:Lcom/yanhua/femv2/ui/wheelview/LoopView;

    invoke-virtual {v0}, Lcom/yanhua/femv2/ui/wheelview/LoopView;->getContent()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v0, ":"

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Lcom/yanhua/femv2/ui/TimerPickerDiaglog;->start_m:Lcom/yanhua/femv2/ui/wheelview/LoopView;

    invoke-virtual {v1}, Lcom/yanhua/femv2/ui/wheelview/LoopView;->getContent()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p1, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    .line 93
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v2, p0, Lcom/yanhua/femv2/ui/TimerPickerDiaglog;->over_h:Lcom/yanhua/femv2/ui/wheelview/LoopView;

    invoke-virtual {v2}, Lcom/yanhua/femv2/ui/wheelview/LoopView;->getContent()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v0, p0, Lcom/yanhua/femv2/ui/TimerPickerDiaglog;->over_m:Lcom/yanhua/femv2/ui/wheelview/LoopView;

    invoke-virtual {v0}, Lcom/yanhua/femv2/ui/wheelview/LoopView;->getContent()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 94
    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_2

    invoke-virtual {p1, v0}, Ljava/lang/String;->compareTo(Ljava/lang/String;)I

    move-result v1

    if-lez v1, :cond_1

    goto :goto_0

    .line 98
    :cond_1
    invoke-virtual {p0}, Lcom/yanhua/femv2/ui/TimerPickerDiaglog;->dismiss()V

    .line 99
    iget-object v1, p0, Lcom/yanhua/femv2/ui/TimerPickerDiaglog;->mcall:Lcom/yanhua/femv2/ui/TimerPickerDiaglog$CallBack;

    invoke-interface {v1, p1, v0}, Lcom/yanhua/femv2/ui/TimerPickerDiaglog$CallBack;->onSelectedTime(Ljava/lang/String;Ljava/lang/String;)V

    goto :goto_1

    .line 95
    :cond_2
    :goto_0
    invoke-virtual {p0}, Lcom/yanhua/femv2/ui/TimerPickerDiaglog;->getContext()Landroid/content/Context;

    move-result-object p1

    invoke-virtual {p0}, Lcom/yanhua/femv2/ui/TimerPickerDiaglog;->getContext()Landroid/content/Context;

    move-result-object v0

    const v1, 0x7f100549

    invoke-virtual {v0, v1}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v0

    invoke-static {p1, v0}, Lcom/yanhua/femv2/utils/ToastUtil;->showTipMessage(Landroid/content/Context;Ljava/lang/String;)V

    return-void

    .line 119
    :cond_3
    invoke-virtual {p0}, Lcom/yanhua/femv2/ui/TimerPickerDiaglog;->dismiss()V

    :goto_1
    return-void
.end method

.method public setData(Ljava/lang/String;Ljava/lang/String;)V
    .locals 5

    .line 76
    invoke-static {p1}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    const/4 v1, 0x1

    const/4 v2, 0x0

    const-string v3, ":"

    if-nez v0, :cond_0

    .line 77
    invoke-static {p1, v3}, Landroid/text/TextUtils;->split(Ljava/lang/String;Ljava/lang/String;)[Ljava/lang/String;

    move-result-object p1

    .line 78
    iget-object v0, p0, Lcom/yanhua/femv2/ui/TimerPickerDiaglog;->start_h:Lcom/yanhua/femv2/ui/wheelview/LoopView;

    aget-object v4, p1, v2

    invoke-static {v4}, Ljava/lang/Integer;->valueOf(Ljava/lang/String;)Ljava/lang/Integer;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/Integer;->intValue()I

    move-result v4

    invoke-virtual {v0, v4}, Lcom/yanhua/femv2/ui/wheelview/LoopView;->setInitPosition(I)V

    .line 79
    iget-object v0, p0, Lcom/yanhua/femv2/ui/TimerPickerDiaglog;->start_m:Lcom/yanhua/femv2/ui/wheelview/LoopView;

    aget-object p1, p1, v1

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(Ljava/lang/String;)Ljava/lang/Integer;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/Integer;->intValue()I

    move-result p1

    invoke-virtual {v0, p1}, Lcom/yanhua/femv2/ui/wheelview/LoopView;->setInitPosition(I)V

    .line 81
    :cond_0
    invoke-static {p2}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result p1

    if-nez p1, :cond_1

    .line 82
    invoke-static {p2, v3}, Landroid/text/TextUtils;->split(Ljava/lang/String;Ljava/lang/String;)[Ljava/lang/String;

    move-result-object p1

    .line 83
    iget-object p2, p0, Lcom/yanhua/femv2/ui/TimerPickerDiaglog;->over_h:Lcom/yanhua/femv2/ui/wheelview/LoopView;

    aget-object v0, p1, v2

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(Ljava/lang/String;)Ljava/lang/Integer;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Integer;->intValue()I

    move-result v0

    invoke-virtual {p2, v0}, Lcom/yanhua/femv2/ui/wheelview/LoopView;->setInitPosition(I)V

    .line 84
    iget-object p2, p0, Lcom/yanhua/femv2/ui/TimerPickerDiaglog;->over_m:Lcom/yanhua/femv2/ui/wheelview/LoopView;

    aget-object p1, p1, v1

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(Ljava/lang/String;)Ljava/lang/Integer;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/Integer;->intValue()I

    move-result p1

    invoke-virtual {p2, p1}, Lcom/yanhua/femv2/ui/wheelview/LoopView;->setInitPosition(I)V

    :cond_1
    return-void
.end method

.method public setListener(Lcom/yanhua/femv2/ui/TimerPickerDiaglog$CallBack;)V
    .locals 0

    .line 71
    iput-object p1, p0, Lcom/yanhua/femv2/ui/TimerPickerDiaglog;->mcall:Lcom/yanhua/femv2/ui/TimerPickerDiaglog$CallBack;

    return-void
.end method
