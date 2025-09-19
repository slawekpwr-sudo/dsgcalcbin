.class Lorg/apache/tools/ant/taskdefs/Execute$Java13CommandLauncher;
.super Lorg/apache/tools/ant/taskdefs/Execute$CommandLauncher;
.source "Execute.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lorg/apache/tools/ant/taskdefs/Execute;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0xa
    name = "Java13CommandLauncher"
.end annotation


# instance fields
.field private myExecWithCWD:Ljava/lang/reflect/Method;


# direct methods
.method public constructor <init>()V
    .locals 5
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/NoSuchMethodException;
        }
    .end annotation

    const/4 v0, 0x0

    .line 807
    invoke-direct {p0, v0}, Lorg/apache/tools/ant/taskdefs/Execute$CommandLauncher;-><init>(Lorg/apache/tools/ant/taskdefs/Execute$1;)V

    .line 810
    sget-object v0, Lorg/apache/tools/ant/taskdefs/Execute;->class$java$lang$Runtime:Ljava/lang/Class;

    if-nez v0, :cond_0

    const-string v0, "java.lang.Runtime"

    invoke-static {v0}, Lorg/apache/tools/ant/taskdefs/Execute;->class$(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v0

    sput-object v0, Lorg/apache/tools/ant/taskdefs/Execute;->class$java$lang$Runtime:Ljava/lang/Class;

    goto :goto_0

    :cond_0
    sget-object v0, Lorg/apache/tools/ant/taskdefs/Execute;->class$java$lang$Runtime:Ljava/lang/Class;

    :goto_0
    const/4 v1, 0x3

    new-array v1, v1, [Ljava/lang/Class;

    const/4 v2, 0x0

    sget-object v3, Lorg/apache/tools/ant/taskdefs/Execute;->array$Ljava$lang$String:Ljava/lang/Class;

    const-string v4, "[Ljava.lang.String;"

    if-nez v3, :cond_1

    invoke-static {v4}, Lorg/apache/tools/ant/taskdefs/Execute;->class$(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v3

    sput-object v3, Lorg/apache/tools/ant/taskdefs/Execute;->array$Ljava$lang$String:Ljava/lang/Class;

    goto :goto_1

    :cond_1
    sget-object v3, Lorg/apache/tools/ant/taskdefs/Execute;->array$Ljava$lang$String:Ljava/lang/Class;

    :goto_1
    aput-object v3, v1, v2

    const/4 v2, 0x1

    sget-object v3, Lorg/apache/tools/ant/taskdefs/Execute;->array$Ljava$lang$String:Ljava/lang/Class;

    if-nez v3, :cond_2

    invoke-static {v4}, Lorg/apache/tools/ant/taskdefs/Execute;->class$(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v3

    sput-object v3, Lorg/apache/tools/ant/taskdefs/Execute;->array$Ljava$lang$String:Ljava/lang/Class;

    goto :goto_2

    :cond_2
    sget-object v3, Lorg/apache/tools/ant/taskdefs/Execute;->array$Ljava$lang$String:Ljava/lang/Class;

    :goto_2
    aput-object v3, v1, v2

    const/4 v2, 0x2

    sget-object v3, Lorg/apache/tools/ant/taskdefs/Execute;->class$java$io$File:Ljava/lang/Class;

    if-nez v3, :cond_3

    const-string v3, "java.io.File"

    invoke-static {v3}, Lorg/apache/tools/ant/taskdefs/Execute;->class$(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v3

    sput-object v3, Lorg/apache/tools/ant/taskdefs/Execute;->class$java$io$File:Ljava/lang/Class;

    goto :goto_3

    :cond_3
    sget-object v3, Lorg/apache/tools/ant/taskdefs/Execute;->class$java$io$File:Ljava/lang/Class;

    :goto_3
    aput-object v3, v1, v2

    const-string v2, "exec"

    invoke-virtual {v0, v2, v1}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v0

    iput-object v0, p0, Lorg/apache/tools/ant/taskdefs/Execute$Java13CommandLauncher;->myExecWithCWD:Ljava/lang/reflect/Method;

    return-void
.end method


# virtual methods
.method public exec(Lorg/apache/tools/ant/Project;[Ljava/lang/String;[Ljava/lang/String;Ljava/io/File;)Ljava/lang/Process;
    .locals 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    const-string v0, "Unable to execute command"

    if-eqz p1, :cond_0

    .line 829
    :try_start_0
    new-instance v1, Ljava/lang/StringBuffer;

    invoke-direct {v1}, Ljava/lang/StringBuffer;-><init>()V

    const-string v2, "Execute:Java13CommandLauncher: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    invoke-static {p2}, Lorg/apache/tools/ant/types/Commandline;->describeCommand([Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    invoke-virtual {v1}, Ljava/lang/StringBuffer;->toString()Ljava/lang/String;

    move-result-object v1

    const/4 v2, 0x4

    invoke-virtual {p1, v1, v2}, Lorg/apache/tools/ant/Project;->log(Ljava/lang/String;I)V

    .line 832
    :cond_0
    iget-object p1, p0, Lorg/apache/tools/ant/taskdefs/Execute$Java13CommandLauncher;->myExecWithCWD:Ljava/lang/reflect/Method;

    invoke-static {}, Ljava/lang/Runtime;->getRuntime()Ljava/lang/Runtime;

    move-result-object v1

    const/4 v2, 0x3

    new-array v2, v2, [Ljava/lang/Object;

    const/4 v3, 0x0

    aput-object p2, v2, v3

    const/4 p2, 0x1

    aput-object p3, v2, p2

    const/4 p2, 0x2

    aput-object p4, v2, p2

    invoke-virtual {p1, v1, v2}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/lang/Process;
    :try_end_0
    .catch Ljava/lang/reflect/InvocationTargetException; {:try_start_0 .. :try_end_0} :catch_1
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    return-object p1

    :catch_0
    move-exception p1

    .line 846
    new-instance p2, Lorg/apache/tools/ant/BuildException;

    invoke-direct {p2, v0, p1}, Lorg/apache/tools/ant/BuildException;-><init>(Ljava/lang/String;Ljava/lang/Throwable;)V

    throw p2

    :catch_1
    move-exception p1

    .line 835
    invoke-virtual {p1}, Ljava/lang/reflect/InvocationTargetException;->getTargetException()Ljava/lang/Throwable;

    move-result-object p1

    .line 836
    instance-of p2, p1, Ljava/lang/ThreadDeath;

    if-nez p2, :cond_2

    .line 838
    instance-of p2, p1, Ljava/io/IOException;

    if-eqz p2, :cond_1

    .line 839
    check-cast p1, Ljava/io/IOException;

    throw p1

    .line 841
    :cond_1
    new-instance p2, Lorg/apache/tools/ant/BuildException;

    invoke-direct {p2, v0, p1}, Lorg/apache/tools/ant/BuildException;-><init>(Ljava/lang/String;Ljava/lang/Throwable;)V

    throw p2

    .line 837
    :cond_2
    check-cast p1, Ljava/lang/ThreadDeath;

    throw p1
.end method
