.class Lorg/android/agoo/control/j;
.super Ljava/lang/Object;
.source "Taobao"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field final synthetic a:Lorg/android/agoo/control/BaseIntentService;


# direct methods
.method constructor <init>(Lorg/android/agoo/control/BaseIntentService;)V
    .locals 0

    .line 102
    iput-object p1, p0, Lorg/android/agoo/control/j;->a:Lorg/android/agoo/control/BaseIntentService;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 4

    .line 105
    sget-object v0, Lcom/taobao/accs/client/a;->g:Ljava/util/concurrent/atomic/AtomicInteger;

    invoke-virtual {v0}, Ljava/util/concurrent/atomic/AtomicInteger;->incrementAndGet()I

    .line 106
    iget-object v0, p0, Lorg/android/agoo/control/j;->a:Lorg/android/agoo/control/BaseIntentService;

    new-instance v1, Lorg/android/agoo/control/NotifManager;

    invoke-direct {v1}, Lorg/android/agoo/control/NotifManager;-><init>()V

    invoke-static {v0, v1}, Lorg/android/agoo/control/BaseIntentService;->access$002(Lorg/android/agoo/control/BaseIntentService;Lorg/android/agoo/control/NotifManager;)Lorg/android/agoo/control/NotifManager;

    .line 107
    iget-object v0, p0, Lorg/android/agoo/control/j;->a:Lorg/android/agoo/control/BaseIntentService;

    invoke-static {v0}, Lorg/android/agoo/control/BaseIntentService;->access$000(Lorg/android/agoo/control/BaseIntentService;)Lorg/android/agoo/control/NotifManager;

    move-result-object v0

    iget-object v1, p0, Lorg/android/agoo/control/j;->a:Lorg/android/agoo/control/BaseIntentService;

    invoke-virtual {v1}, Lorg/android/agoo/control/BaseIntentService;->getApplicationContext()Landroid/content/Context;

    move-result-object v1

    invoke-virtual {v0, v1}, Lorg/android/agoo/control/NotifManager;->init(Landroid/content/Context;)V

    .line 108
    iget-object v0, p0, Lorg/android/agoo/control/j;->a:Lorg/android/agoo/control/BaseIntentService;

    new-instance v1, Lorg/android/agoo/message/MessageService;

    invoke-direct {v1}, Lorg/android/agoo/message/MessageService;-><init>()V

    invoke-static {v0, v1}, Lorg/android/agoo/control/BaseIntentService;->access$102(Lorg/android/agoo/control/BaseIntentService;Lorg/android/agoo/message/MessageService;)Lorg/android/agoo/message/MessageService;

    .line 109
    iget-object v0, p0, Lorg/android/agoo/control/j;->a:Lorg/android/agoo/control/BaseIntentService;

    invoke-static {v0}, Lorg/android/agoo/control/BaseIntentService;->access$100(Lorg/android/agoo/control/BaseIntentService;)Lorg/android/agoo/message/MessageService;

    move-result-object v0

    iget-object v1, p0, Lorg/android/agoo/control/j;->a:Lorg/android/agoo/control/BaseIntentService;

    invoke-virtual {v1}, Lorg/android/agoo/control/BaseIntentService;->getApplicationContext()Landroid/content/Context;

    move-result-object v1

    invoke-virtual {v0, v1}, Lorg/android/agoo/message/MessageService;->a(Landroid/content/Context;)V

    .line 110
    iget-object v0, p0, Lorg/android/agoo/control/j;->a:Lorg/android/agoo/control/BaseIntentService;

    new-instance v1, Lorg/android/agoo/control/AgooFactory;

    invoke-direct {v1}, Lorg/android/agoo/control/AgooFactory;-><init>()V

    invoke-static {v0, v1}, Lorg/android/agoo/control/BaseIntentService;->access$202(Lorg/android/agoo/control/BaseIntentService;Lorg/android/agoo/control/AgooFactory;)Lorg/android/agoo/control/AgooFactory;

    .line 111
    iget-object v0, p0, Lorg/android/agoo/control/j;->a:Lorg/android/agoo/control/BaseIntentService;

    invoke-static {v0}, Lorg/android/agoo/control/BaseIntentService;->access$200(Lorg/android/agoo/control/BaseIntentService;)Lorg/android/agoo/control/AgooFactory;

    move-result-object v0

    iget-object v1, p0, Lorg/android/agoo/control/j;->a:Lorg/android/agoo/control/BaseIntentService;

    invoke-virtual {v1}, Lorg/android/agoo/control/BaseIntentService;->getApplicationContext()Landroid/content/Context;

    move-result-object v1

    iget-object v2, p0, Lorg/android/agoo/control/j;->a:Lorg/android/agoo/control/BaseIntentService;

    invoke-static {v2}, Lorg/android/agoo/control/BaseIntentService;->access$000(Lorg/android/agoo/control/BaseIntentService;)Lorg/android/agoo/control/NotifManager;

    move-result-object v2

    iget-object v3, p0, Lorg/android/agoo/control/j;->a:Lorg/android/agoo/control/BaseIntentService;

    invoke-static {v3}, Lorg/android/agoo/control/BaseIntentService;->access$100(Lorg/android/agoo/control/BaseIntentService;)Lorg/android/agoo/message/MessageService;

    move-result-object v3

    invoke-virtual {v0, v1, v2, v3}, Lorg/android/agoo/control/AgooFactory;->init(Landroid/content/Context;Lorg/android/agoo/control/NotifManager;Lorg/android/agoo/message/MessageService;)V

    return-void
.end method
