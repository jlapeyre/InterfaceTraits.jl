# Borrowed from QuantumOpticsBase
using Test
using InterfaceTraits
using JET

# JET's `ReportPass` API was removed in newer JET versions. The default `:basic`
# mode does not report "may throw" (`UncaughtExceptionReport`) for the runtime
# errors we raise on purpose (mostly on malformed user input).
@testset "jet" begin
    if get(ENV, "INTERFACE_TRAITS_JET_TEST", "") == "true"
        rep = report_package(InterfaceTraits; mode=:basic)
        @show rep
        @test length(JET.get_reports(rep)) == 0
    end
end # testset
