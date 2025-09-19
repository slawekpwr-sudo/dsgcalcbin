.class public Lcom/umeng/message/inapp/UmengInAppClickHandler;
.super Ljava/lang/Object;
.source "UmengInAppClickHandler.java"

# interfaces
.implements Lcom/umeng/message/inapp/UInAppHandler;


# static fields
.field private static final a:Ljava/lang/String;


# instance fields
.field private b:Ljava/lang/String;

.field private c:Ljava/lang/String;

.field private d:Ljava/lang/String;


# direct methods
.method static constructor <clinit>()V
    .locals 1

    .line 16
    const-class v0, Lcom/umeng/message/inapp/UmengInAppClickHandler;

    invoke-virtual {v0}, Ljava/lang/Class;->getName()Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lcom/umeng/message/inapp/UmengInAppClickHandler;->a:Ljava/lang/String;

    return-void
.end method

.method public constructor <init>()V
    .locals 1

    .line 15
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x0

    .line 17
    iput-object v0, p0, Lcom/umeng/message/inapp/UmengInAppClickHandler;->b:Ljava/lang/String;

    .line 18
    iput-object v0, p0, Lcom/umeng/message/inapp/UmengInAppClickHandler;->c:Ljava/lang/String;

    .line 19
    iput-object v0, p0, Lcom/umeng/message/inapp/UmengInAppClickHandler;->d:Ljava/lang/String;

    return-void
.end method


# virtual methods
.method public final handleInAppMessage(Landroid/app/Activity;Lcom/umeng/message/entity/UInAppMessage;I)V
    .locals 0

    packed-switch p3, :pswitch_data_0

    goto :goto_0

    .line 35
    :pswitch_0
    iget-object p3, p2, Lcom/umeng/message/entity/UInAppMessage;->customButtonActionType:Ljava/lang/String;

    iput-object p3, p0, Lcom/umeng/message/inapp/UmengInAppClickHandler;->b:Ljava/lang/String;

    .line 36
    iget-object p3, p2, Lcom/umeng/message/entity/UInAppMessage;->customButtonActivity:Ljava/lang/String;

    iput-object p3, p0, Lcom/umeng/message/inapp/UmengInAppClickHandler;->c:Ljava/lang/String;

    .line 37
    iget-object p2, p2, Lcom/umeng/message/entity/UInAppMessage;->customButtonUrl:Ljava/lang/String;

    iput-object p2, p0, Lcom/umeng/message/inapp/UmengInAppClickHandler;->d:Ljava/lang/String;

    goto :goto_0

    .line 40
    :pswitch_1
    iget-object p3, p2, Lcom/umeng/message/entity/UInAppMessage;->plainTextActionType:Ljava/lang/String;

    iput-object p3, p0, Lcom/umeng/message/inapp/UmengInAppClickHandler;->b:Ljava/lang/String;

    .line 41
    iget-object p3, p2, Lcom/umeng/message/entity/UInAppMessage;->plainTextActivity:Ljava/lang/String;

    iput-object p3, p0, Lcom/umeng/message/inapp/UmengInAppClickHandler;->c:Ljava/lang/String;

    .line 42
    iget-object p2, p2, Lcom/umeng/message/entity/UInAppMessage;->plainTextUrl:Ljava/lang/String;

    iput-object p2, p0, Lcom/umeng/message/inapp/UmengInAppClickHandler;->d:Ljava/lang/String;

    goto :goto_0

    .line 30
    :pswitch_2
    iget-object p3, p2, Lcom/umeng/message/entity/UInAppMessage;->bottom_action_type:Ljava/lang/String;

    iput-object p3, p0, Lcom/umeng/message/inapp/UmengInAppClickHandler;->b:Ljava/lang/String;

    .line 31
    iget-object p3, p2, Lcom/umeng/message/entity/UInAppMessage;->bottom_action_activity:Ljava/lang/String;

    iput-object p3, p0, Lcom/umeng/message/inapp/UmengInAppClickHandler;->c:Ljava/lang/String;

    .line 32
    iget-object p2, p2, Lcom/umeng/message/entity/UInAppMessage;->bottom_action_url:Ljava/lang/String;

    iput-object p2, p0, Lcom/umeng/message/inapp/UmengInAppClickHandler;->d:Ljava/lang/String;

    goto :goto_0

    .line 25
    :pswitch_3
    iget-object p3, p2, Lcom/umeng/message/entity/UInAppMessage;->action_type:Ljava/lang/String;

    iput-object p3, p0, Lcom/umeng/message/inapp/UmengInAppClickHandler;->b:Ljava/lang/String;

    .line 26
    iget-object p3, p2, Lcom/umeng/message/entity/UInAppMessage;->action_activity:Ljava/lang/String;

    iput-object p3, p0, Lcom/umeng/message/inapp/UmengInAppClickHandler;->c:Ljava/lang/String;

    .line 27
    iget-object p2, p2, Lcom/umeng/message/entity/UInAppMessage;->action_url:Ljava/lang/String;

    iput-object p2, p0, Lcom/umeng/message/inapp/UmengInAppClickHandler;->d:Ljava/lang/String;

    .line 48
    :goto_0
    iget-object p2, p0, Lcom/umeng/message/inapp/UmengInAppClickHandler;->b:Ljava/lang/String;

    invoke-static {p2}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result p2

    if-nez p2, :cond_2

    .line 49
    iget-object p2, p0, Lcom/umeng/message/inapp/UmengInAppClickHandler;->b:Ljava/lang/String;

    const-string p3, "go_activity"

    invoke-static {p3, p2}, Landroid/text/TextUtils;->equals(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Z

    move-result p2

    if-eqz p2, :cond_0

    .line 50
    iget-object p2, p0, Lcom/umeng/message/inapp/UmengInAppClickHandler;->c:Ljava/lang/String;

    invoke-virtual {p0, p1, p2}, Lcom/umeng/message/inapp/UmengInAppClickHandler;->openActivity(Landroid/app/Activity;Ljava/lang/String;)V

    return-void

    .line 54
    :cond_0
    iget-object p2, p0, Lcom/umeng/message/inapp/UmengInAppClickHandler;->b:Ljava/lang/String;

    const-string p3, "go_url"

    invoke-static {p3, p2}, Landroid/text/TextUtils;->equals(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Z

    move-result p2

    if-eqz p2, :cond_1

    .line 55
    iget-object p2, p0, Lcom/umeng/message/inapp/UmengInAppClickHandler;->d:Ljava/lang/String;

    invoke-virtual {p0, p1, p2}, Lcom/umeng/message/inapp/UmengInAppClickHandler;->openUrl(Landroid/app/Activity;Ljava/lang/String;)V

    return-void

    .line 59
    :cond_1
    iget-object p1, p0, Lcom/umeng/message/inapp/UmengInAppClickHandler;->b:Ljava/lang/String;

    const-string p2, "go_app"

    invoke-static {p2, p1}, Landroid/text/TextUtils;->equals(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Z

    :cond_2
    return-void

    nop

    :pswitch_data_0
    .packed-switch 0x10
        :pswitch_3
        :pswitch_2
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method

.method public openActivity(Landroid/app/Activity;Ljava/lang/String;)V
    .locals 6

    if-eqz p2, :cond_1

    .line 67
    :try_start_0
    invoke-virtual {p2}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    if-eqz v0, :cond_0

    goto :goto_0

    .line 70
    :cond_0
    sget-object v0, Lcom/umeng/message/inapp/UmengInAppClickHandler;->a:Ljava/lang/String;

    const/4 v1, 0x2

    const/4 v2, 0x1

    new-array v2, v2, [Ljava/lang/String;

    const/4 v3, 0x0

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v5, "\u6253\u5f00Activity: "

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    aput-object v4, v2, v3

    invoke-static {v0, v1, v2}, Lcom/umeng/commonsdk/debug/UMLog;->mutlInfo(Ljava/lang/String;I[Ljava/lang/String;)V

    .line 71
    new-instance v0, Landroid/content/Intent;

    invoke-direct {v0}, Landroid/content/Intent;-><init>()V

    .line 72
    invoke-virtual {v0, p1, p2}, Landroid/content/Intent;->setClassName(Landroid/content/Context;Ljava/lang/String;)Landroid/content/Intent;

    const/high16 p2, 0x20000000

    .line 73
    invoke-virtual {v0, p2}, Landroid/content/Intent;->setFlags(I)Landroid/content/Intent;

    .line 74
    invoke-virtual {p1, v0}, Landroid/app/Activity;->startActivity(Landroid/content/Intent;)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception p1

    .line 76
    invoke-virtual {p1}, Ljava/lang/Exception;->printStackTrace()V

    :cond_1
    :goto_0
    return-void
.end method

.method public openUrl(Landroid/app/Activity;Ljava/lang/String;)V
    .locals 6

    if-eqz p2, :cond_1

    .line 82
    :try_start_0
    invoke-virtual {p2}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    if-eqz v0, :cond_0

    goto :goto_0

    .line 85
    :cond_0
    sget-object v0, Lcom/umeng/message/inapp/UmengInAppClickHandler;->a:Ljava/lang/String;

    const/4 v1, 0x2

    const/4 v2, 0x1

    new-array v2, v2, [Ljava/lang/String;

    const/4 v3, 0x0

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v5, "\u6253\u5f00\u94fe\u63a5: "

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    aput-object v4, v2, v3

    invoke-static {v0, v1, v2}, Lcom/umeng/commonsdk/debug/UMLog;->mutlInfo(Ljava/lang/String;I[Ljava/lang/String;)V

    .line 86
    new-instance v0, Landroid/content/Intent;

    const-string v1, "android.intent.action.VIEW"

    invoke-static {p2}, Landroid/net/Uri;->parse(Ljava/lang/String;)Landroid/net/Uri;

    move-result-object p2

    invoke-direct {v0, v1, p2}, Landroid/content/Intent;-><init>(Ljava/lang/String;Landroid/net/Uri;)V

    .line 87
    invoke-virtual {p1, v0}, Landroid/app/Activity;->startActivity(Landroid/content/Intent;)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception p1

    .line 89
    invoke-virtual {p1}, Ljava/lang/Exception;->printStackTrace()V

    :cond_1
    :goto_0
    return-void
.end method
