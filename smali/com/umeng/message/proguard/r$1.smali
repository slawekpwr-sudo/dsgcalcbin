.class final Lcom/umeng/message/proguard/r$1;
.super Ljava/lang/Object;
.source "UPushSdk.java"

# interfaces
.implements Lcom/taobao/accs/IProcessName;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/umeng/message/proguard/r;->a(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x8
    name = null
.end annotation


# instance fields
.field final synthetic a:Ljava/lang/String;


# direct methods
.method constructor <init>(Ljava/lang/String;)V
    .locals 0

    .line 40
    iput-object p1, p0, Lcom/umeng/message/proguard/r$1;->a:Ljava/lang/String;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public getCurrProcessName()Ljava/lang/String;
    .locals 1

    .line 43
    iget-object v0, p0, Lcom/umeng/message/proguard/r$1;->a:Ljava/lang/String;

    return-object v0
.end method
